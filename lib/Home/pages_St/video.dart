import 'package:eduction/core/ui/Text_style.dart';
import 'package:eduction/core/ui/config/AppColor.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Video extends ConsumerStatefulWidget {
  const Video({super.key});

  @override
  ConsumerState<Video> createState() => _VideoState();
}

class _VideoState extends ConsumerState<Video> {
  // Placeholder data
  final String _title = 'عنوان الفيديو التجريبي';
  final String _caption =
      'هذا وصف قصير للفيديو يشرح محتوى المقطع أو نقاط التعلم الرئيسية بشكل موجز.';
  final String _teacherName = 'الأستاذة ليلى';
  final String _teacherImage = 'asset/Ellipse 1923.png';
  final double _rating = 4.5;
  final int _views = 1234;
  // which section to show: true => videos (default), false => resources
  bool _showVideos = true;
  int _animDirection = 1;
  // animation direction: 1 => left-to-right (videos enter from right), -1 => opposite

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Video'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black87),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Video placeholder (16:9)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        'asset/Rectangle 1400.png',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black45,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          iconSize: 48,
                          color: Colors.white,
                          icon: Icon(Icons.play_arrow),
                          onPressed: () =>
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Play video (placeholder)'),
                                ),
                              ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),

              // Time/progress bar (placeholder)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LinearProgressIndicator(
                    value: 0.25, // placeholder progress
                    minHeight: 5,
                    backgroundColor: Colors.grey.shade300,
                    color: AppColor.primary,
                  ),
                  SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '0:20',
                        style: TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                      Text(
                        '4:00',
                        style: TextStyle(color: Colors.black54, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 12),

              // Teacher + tag + views
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Views and eye icon (left)
                  Row(
                    children: [
                      Icon(
                        Icons.remove_red_eye,
                        size: 18,
                        color: Colors.black54,
                      ),
                      SizedBox(width: 6),
                      Text('$_views', style: TextStyle(color: Colors.black54)),
                    ],
                  ),

                  // Tag, teacher name and avatar (right)
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            _teacherName,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColor.primary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'رياضيات',
                              textAlign: TextAlign.center,
                              style: AppStyles.head.copyWith(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 10),
                      CircleAvatar(
                        radius: 22,
                        backgroundImage: AssetImage(_teacherImage),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 12),

              // Title
              Text(
                _title,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                textAlign: TextAlign.right,
              ),
              SizedBox(height: 8),

              // Caption
              Text(_caption, style: TextStyle(color: Colors.black87)),
              SizedBox(height: 12),

              // Rating row: stars + rating value
              Row(
                children: [
                  Row(
                    children: List.generate(5, (i) {
                      if (i < _rating.floor())
                        return Icon(Icons.star, color: Colors.amber, size: 18);
                      if (i == _rating.floor() &&
                          (_rating - _rating.floor()) >= 0.5)
                        return Icon(
                          Icons.star_half,
                          color: Colors.amber,
                          size: 18,
                        );
                      return Icon(
                        Icons.star_border,
                        color: Colors.amber,
                        size: 18,
                      );
                    }),
                  ),
                  SizedBox(width: 8),
                  Text(
                    _rating.toStringAsFixed(1),
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(width: 12),
                  Text(
                    '($_views مشاهدة)',
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Small two-tab selector (resources first visually)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _sectionTab(
                    context,
                    title: 'الموارد الإضافية',
                    selected: !_showVideos,
                    onTap: () => setState(() {
                      _animDirection = -1;
                      _showVideos = false;
                    }),
                  ),
                  SizedBox(width: 8),
                  _sectionTab(
                    context,
                    title: 'قائمة الفيديوهات',
                    selected: _showVideos,
                    onTap: () => setState(() {
                      _animDirection = 1;
                      _showVideos = true;
                    }),
                  ),
                ],
              ),

              SizedBox(height: 12),

              // AnimatedSwitcher for section content
              AnimatedSwitcher(
                duration: Duration(milliseconds: 350),
                transitionBuilder: (child, anim) {
                  final beginOffset = Offset(0.18 * _animDirection, 0);
                  final offsetAnim = Tween<Offset>(
                    begin: beginOffset,
                    end: Offset.zero,
                  ).animate(anim);
                  return SlideTransition(
                    position: offsetAnim,
                    child: FadeTransition(opacity: anim, child: child),
                  );
                },
                child: _showVideos
                    ? Column(
                        key: ValueKey('videos'),
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              'قائمة الفيديوهات',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: 6,
                            separatorBuilder: (_, __) => SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              return _videoListItemVertical(
                                context,
                                image: 'asset/Rectangle 1394.png',
                                title: 'عنوان الفيديو ${index + 1}',
                                rank: 4.5 - (index % 3) * 0.5,
                                caption: 'وصف مختصر للفيديو ${index + 1}',
                                time: '0:${20 + index * 15}',
                                views: 200 + index * 120,
                              );
                            },
                          ),
                        ],
                      )
                    : Column(
                        key: ValueKey('resources'),
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var i = 0; i < 4; i++)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8.0,
                              ),
                              child: _pdfResourceItem(
                                context,
                                title: 'ملف المورد ${i + 1}.pdf',
                                progress: [0.0, 0.45, 0.8, 1.0][i % 4],
                                onAction: () =>
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          [0.0, 0.45, 0.8, 1.0][i % 4] >= 1.0
                                              ? 'فتح'
                                              : 'تحميل',
                                        ),
                                      ),
                                    ),
                              ),
                            ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper: a compact horizontal video item used in "قائمة الفيديوهات"
  // ...existing code...

  // Small tab widget for choosing section
  Widget _sectionTab(
    BuildContext context, {
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColor.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? Colors.transparent : Colors.grey.shade300,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // Vertical list item for the main video list (image at left, text on right for RTL)
  Widget _videoListItemVertical(
    BuildContext context, {
    required String image,
    required String title,
    required double rank,
    required String caption,
    required String time,
    required int views,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // Thumbnail
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  image,
                  width: 120,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 12),
              // Text content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Title + rank
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.star, size: 14, color: Colors.amber),
                              SizedBox(width: 4),
                              Text(
                                rank.toStringAsFixed(1),
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),

                        Text(
                          title,
                          textAlign: TextAlign.right,
                          style: TextStyle(fontWeight: FontWeight.w700),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    // Caption
                    Text(
                      caption,
                      textAlign: TextAlign.right,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    SizedBox(height: 8),
                    // Time and views
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.access_time,
                              size: 14,
                              color: Colors.grey[700],
                            ),
                            SizedBox(width: 6),
                            Text(time, style: TextStyle(fontSize: 12)),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              '$views',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(
                              Icons.remove_red_eye,
                              size: 14,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper: pdf resource row with progress and action button
  Widget _pdfResourceItem(
    BuildContext context, {
    required String title,
    required double progress,
    required VoidCallback onAction,
  }) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.picture_as_pdf, color: Colors.red, size: 36),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(height: 6),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: Colors.grey.shade300,
                  color: AppColor.primary,
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    Text('${(progress * 100).toStringAsFixed(0)}%'),
                    Spacer(),
                    TextButton(
                      onPressed: onAction,
                      child: Text(progress >= 1.0 ? 'فتح' : 'تحميل'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
