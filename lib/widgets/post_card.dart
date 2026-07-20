import 'dart:async';
import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../screens/edit_caption_screen.dart';
import '../theme/app_theme.dart';
import 'product_info_box.dart';
import 'quick_share_row.dart';
import 'safe_network_image.dart';
import 'status_badge.dart';

class PostCard extends StatefulWidget {
  final PostModel post;
  final bool isActive;
  final int index;
  final int total;
  final void Function(String platform) onShare;

  const PostCard({
    super.key,
    required this.post,
    required this.isActive,
    required this.index,
    required this.total,
    required this.onShare,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _productBoxVisible = false;
  bool _captionExpanded = false;
  Timer? _delayTimer;
  late String _caption;

  @override
  void initState() {
    super.initState();
    _caption = widget.post.caption;
    if (widget.isActive) _startDelay();
  }

  @override
  void didUpdateWidget(covariant PostCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _startDelay();
    } else if (!widget.isActive && oldWidget.isActive) {
      _delayTimer?.cancel();
      setState(() => _productBoxVisible = false);
    }
  }

  void _startDelay() {
    _delayTimer?.cancel();
    _delayTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _productBoxVisible = true);
    });
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    super.dispose();
  }

  Future<void> _openEditCaption() async {
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => EditCaptionScreen(initialCaption: _caption),
        fullscreenDialog: true,
      ),
    );
    if (result != null) setState(() => _caption = result);
  }

  void _openProductLink() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening store page for ${widget.post.productName}...'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  List<TextSpan> _parseBoldSpans(String text, TextStyle base) {
    final spans = <TextSpan>[];
    final pattern = RegExp(r'\*\*(.+?)\*\*');
    int last = 0;
    for (final match in pattern.allMatches(text)) {
      if (match.start > last) {
        spans.add(TextSpan(text: text.substring(last, match.start)));
      }
      spans.add(TextSpan(
        text: match.group(1),
        style: const TextStyle(
            fontFamily: 'Oriflame Sans 2.0', fontWeight: FontWeight.w700),
      ));
      last = match.end;
    }
    if (last < text.length) {
      spans.add(TextSpan(text: text.substring(last)));
    }
    return spans;
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    return Stack(
      fit: StackFit.expand,
      children: [
        SafeNetworkImage(url: post.imageUrl),
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black87],
              stops: [0.5, 1.0],
            ),
          ),
        ),
        // Top row: avatar + badge/community label + "X of Y" pill.
        Positioned(
          top: 10,
          left: 10,
          right: 10,
          child: Row(
            children: [
              SafeCircleAvatar(
                url: post.authorAvatarUrl,
                radius: 16,
                borderColor: Colors.white,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StatusBadge(
                      text: post.badgeText,
                      gradient:
                          post.badgeText.toLowerCase().contains('trending')
                              ? AppColors.orangeBadgeGradient
                              : AppColors.pinkBadgeGradient,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      post.communityLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontFamily: 'Quicksand',
                          color: Colors.white,
                          fontSize: 10),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black45,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text('${widget.index + 1} of ${widget.total}',
                    style: const TextStyle(
                        fontFamily: 'Quicksand',
                        color: Colors.white,
                        fontSize: 10)),
              ),
            ],
          ),
        ),
        // Dots indicator.
        Positioned(
          top: 214,
          right: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.28),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: List.generate(widget.total, (i) {
                final bool current = i == widget.index;
                return Container(
                  margin: EdgeInsets.only(top: i == 0 ? 0 : 3),
                  width: current ? 6 : 4,
                  height: current ? 6 : 4,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: current ? AppColors.primaryGreen : Colors.white,
                  ),
                );
              }),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 54),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductInfoBox(
                  post: post,
                  visible: _productBoxVisible,
                  onTap: _openProductLink,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.captionCardBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.music_note,
                                color: Colors.white, size: 12),
                            const SizedBox(width: 4),
                            Expanded(
                              child: RichText(
                                overflow: TextOverflow.ellipsis,
                                text: TextSpan(
                                  style: const TextStyle(
                                      fontFamily: 'Quicksand',
                                      color: Colors.white,
                                      fontSize: 11),
                                  children: [
                                    const TextSpan(text: 'Recommended: '),
                                    TextSpan(
                                      text: post.songRecommendation,
                                      style: const TextStyle(
                                          fontFamily: 'Quicksand',
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.captionCardBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Stack(
                          children: [
                            GestureDetector(
                              onTap: _openEditCaption,
                              child: Padding(
                                padding: EdgeInsets.only(
                                    right: _captionExpanded ? 26 : 0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AnimatedSize(
                                      duration:
                                          const Duration(milliseconds: 250),
                                      curve: Curves.easeOut,
                                      alignment: Alignment.topLeft,
                                      child: RichText(
                                        maxLines: _captionExpanded ? null : 3,
                                        overflow: _captionExpanded
                                            ? TextOverflow.visible
                                            : TextOverflow.ellipsis,
                                        text: TextSpan(
                                          style: AppTextStyles.caption,
                                          children: _parseBoldSpans(
                                              _caption, AppTextStyles.caption),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () => setState(() =>
                                          _captionExpanded = !_captionExpanded),
                                      child: Text(
                                        _captionExpanded
                                            ? 'see less'
                                            : 'see more',
                                        style: const TextStyle(
                                          fontFamily: 'Oriflame Sans 2.0',
                                          color: Colors.white70,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Use my referral code: ${post.referralCode}',
                                      style: const TextStyle(
                                        fontFamily: 'Oriflame Sans 2.0',
                                        color: Colors.white70,
                                        fontSize: 10.5,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                    Text(
                                      'Use my referral link: ${post.referralLink}',
                                      style: const TextStyle(
                                        fontFamily: 'Oriflame Sans 2.0',
                                        color: Colors.white70,
                                        fontSize: 10.5,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Edit button — only shows once the caption is
                            // expanded (full caption visible), top-right.
                            if (_captionExpanded)
                              Positioned(
                                top: 0,
                                right: 0,
                                child: GestureDetector(
                                  onTap: _openEditCaption,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.35),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.edit,
                                      size: 14,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      QuickShareRow(onShareTap: widget.onShare),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}