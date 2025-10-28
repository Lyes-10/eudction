import 'package:eduction/Home/pages_St/Rells.dart';
import 'package:eduction/core/ui/Button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eduction/core/ui/config/AppColor.dart';
import 'package:flutter_riverpod/legacy.dart';

// Simple profile model
class ProfileData {
  final String name;
  final String email;

  ProfileData({required this.name, required this.email});
}

final profileProvider = StateProvider<ProfileData>(
  (ref) => ProfileData(name: 'اسم المستخدم', email: 'user@example.com'),
);

class ProfileStPage extends ConsumerWidget {
  const ProfileStPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('ملفي الشخصي', style: TextStyle(color: cs.onBackground)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header: avatar at left, name/email at right
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // small edit icon circle
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Color(0xffE2F7FF),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.mode_edit_outline,
                        color: AppColor.primary,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          profile.name,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          profile.email,
                          textAlign: TextAlign.right,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12),
                  CircleAvatar(
                    radius: 36,
                    backgroundImage: AssetImage('asset/Ellipse 340.png'),
                  ),
                ],
              ),
            ),

            SizedBox(height: 18),

            // Outlined menu container with 7 items
            Builder(
              builder: (ctx) {
                final borderColor = Theme.of(ctx).brightness == Brightness.dark
                    ? Colors.white24
                    : Colors.grey.shade300;
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: borderColor, width: 1),
                    color: Colors.transparent,
                  ),
                  child: Column(
                    children: [
                      _profileMenuItem(
                        ctx,
                        Icons.school,
                        'دوراتي',
                        'إدارة دوراتي',
                        MyCoursesPage(),
                      ),
                      _divider(ctx),
                      _profileMenuItem(
                        ctx,
                        Icons.bookmark,
                        'بطاقاتي المحفوظة',
                        'وصول سريع لبطاقاتك',
                        SavedCardsPage(),
                      ),
                      _divider(ctx),
                      _profileMenuItem(
                        ctx,
                        Icons.video_library,
                        'ريلز المحفوظة',
                        'مقاطع محفوظة للمشاهدة لاحقًا',
                        Rells(),
                      ),
                      _divider(ctx),
                      _profileMenuItem(
                        ctx,
                        Icons.history,
                        'المحفوظات',
                        'عرض السجل',
                        HistoryPage(),
                      ),
                      _divider(ctx),
                      _profileMenuItem(
                        ctx,
                        Icons.settings,
                        'الإعدادات',
                        'تخصيص التطبيق',
                        SettingsPage(),
                      ),
                      _divider(ctx),
                      _profileMenuItem(
                        ctx,
                        Icons.help_outline,
                        '❓ المساعدة / FAQ',
                        'أسئلة شائعة ودعم',
                        HelpPage(),
                      ),
                      _divider(ctx),
                      _profileMenuItem(
                        ctx,
                        Icons.gavel,
                        'الشروط والسياسات',
                        'عرض الشروط وسياسة الخصوصية',
                        TermsPage(),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 20),
            CommonButton(
              text: 'تسجيل الخروج',
              onPressed: () {},
              background: Colors.red,
              textColor: Colors.white,
              borderRadius: 30,
            ),
          ],
        ),
      ),
    );
  }
}

Widget _divider(BuildContext context) => Divider(
  height: 1,
  thickness: 1,
  color: Theme.of(context).brightness == Brightness.dark
      ? Colors.white12
      : Colors.grey[200],
);
Widget _profileMenuItem(
  BuildContext context,
  IconData icon,
  String title,
  String subtitle,
  Widget page,
) {
  final cs = Theme.of(context).colorScheme;
  final iconBg = cs.primary.withOpacity(0.12);
  final iconColor = cs.primary;
  final titleColor = cs.onBackground;
  final subtitleColor = cs.onBackground.withOpacity(0.75);

  return ListTile(
    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    leading: Icon(Icons.arrow_back_ios, size: 16, color: subtitleColor),
    title: Text(
      title,
      textAlign: TextAlign.right,
      style: TextStyle(fontWeight: FontWeight.w600, color: titleColor),
    ),
    subtitle: Text(
      subtitle,
      textAlign: TextAlign.right,
      style: TextStyle(fontSize: 12, color: subtitleColor),
    ),
    trailing: Icon(icon, color: Colors.black, size: 20),
    onTap: () =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => page)),
  );
}

// Stub pages
class MyCoursesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('دوراتي')),
    body: Center(child: Text('دوراتي')),
  );
}

class SavedCardsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('بطاقاتي المحفوظة')),
    body: Center(child: Text('بطاقاتي المحفوظة')),
  );
}

class SavedReelsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('ريلز المحفوظة')),
    body: Center(child: Text('ريلز المحفوظة')),
  );
}

class HistoryPage extends StatefulWidget {
  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  String selectedTab = 'الدروس';

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('المحفوظات'),
      centerTitle: true,
      leading: IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
    ),
    body: Center(
      child: Container(
        constraints: BoxConstraints(maxWidth: 500),
        child: Column(
          children: [
            // Tabs
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  _tabButton('الكل'),
                  _tabButton('الدروس'),
                  _tabButton('الدورات'),
                  _tabButton('المكتبة'),
                ],
              ),
            ),

            // Content List
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16),
                children: [
                  // Date Header
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      '25 أوت 2025',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),

                  // Lesson Cards
                  _lessonCard(
                    image: 'asset/Subtract.png',
                    title: 'درس الكسور',
                    subtitle: 'شرح مبسط لأساسيات الكسور مع أمثلة تطبيقية',
                    instructor: 'الأستاذ أحمد',
                    rating: 4.2,
                    buttonText: 'بالملفات',
                  ),
                  SizedBox(height: 12),
                  _lessonCard(
                    image: 'asset/Subtract.png',
                    title: 'درس الكسور',
                    subtitle: 'شرح مبسط لأساسيات الكسور مع أمثلة تطبيقية',
                    instructor: 'الأستاذ أحمد',
                    rating: 4.2,
                    buttonText: 'بالملفات',
                  ),

                  // Another Date Header
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      '25 أوت 2025',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),

                  // Course Cards
                  _courseCard(
                    image: 'asset/Subtract.png',
                    title: 'أساسيات البرمجة',
                    subtitle:
                        'دورة للمبتدئين لتعلم أساسيات البرمجة بطرق بسيطة وفعالة تخولك',
                    duration: '12 فيديو',
                    views: '341 مشاهدة',
                    rating: 4.2,
                    level: 'أساسي',
                  ),
                  SizedBox(height: 12),
                  _courseCard(
                    image: 'asset/Subtract.png',
                    title: 'أساسيات البرمجة',
                    subtitle:
                        'دورة للمبتدئين لتعلم أساسيات البرمجة بطرق بسيطة وفعالة تخولك',
                    duration: '12 فيديو',
                    views: '341 مشاهدة',
                    rating: 4.2,
                    level: 'أساسي',
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _tabButton(String label) {
    final isSelected = selectedTab == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = label),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey.shade700,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _lessonCard({
    required String image,
    required String title,
    required String subtitle,
    required String instructor,
    required double rating,
    required String buttonText,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 120,
                    height: 80,

                    child: Image.asset(image, fit: BoxFit.cover),
                  ),
                ),
                SizedBox(width: 12),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        title,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        subtitle,
                        textAlign: TextAlign.right,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 6,
                                  ),
                                  minimumSize: Size(0, 0),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  elevation: 0,
                                ),
                                child: Text(
                                  buttonText,
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),

                          Row(
                            children: [
                              Text(
                                rating.toString(),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 4),
                              ...List.generate(5, (index) {
                                return Icon(
                                  index < rating.floor()
                                      ? Icons.star
                                      : Icons.star_border,
                                  size: 14,
                                  color: Colors.amber,
                                );
                              }),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            instructor,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.person,
                            size: 14,
                            color: Colors.grey.shade600,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Delete button
          // Positioned(
          //   top: 8,
          //   right: 8,
          //   child: GestureDetector(
          //     onTap: () {},
          //     child: Container(
          //       padding: EdgeInsets.all(4),
          //       decoration: BoxDecoration(
          //         color: Colors.red,
          //         shape: BoxShape.circle,
          //       ),
          //       child: Icon(Icons.close, size: 16, color: Colors.white),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _courseCard({
    required String image,
    required String title,
    required String subtitle,
    required String duration,
    required String views,
    required double rating,
    required String level,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              children: [
                // Image with duration badge
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        width: 120,
                        height: 80,

                        child: Image.asset(image, fit: BoxFit.cover),
                      ),
                    ),
                    Positioned(
                      bottom: 4,
                      left: 4,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          children: [
                            Text(
                              duration,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                            SizedBox(width: 2),
                            Icon(
                              Icons.play_circle_outline,
                              size: 12,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 12),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        title,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        subtitle,
                        textAlign: TextAlign.right,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            rating.toString(),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 4),
                          ...List.generate(5, (index) {
                            return Icon(
                              index < rating.floor()
                                  ? Icons.star
                                  : Icons.star_border,
                              size: 14,
                              color: Colors.amber,
                            );
                          }),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              minimumSize: Size(0, 0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              'اطلع عليه',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                level,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.signal_cellular_alt,
                                size: 14,
                                color: Colors.grey.shade600,
                              ),
                              SizedBox(width: 8),
                              Text(
                                views,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.remove_red_eye_outlined,
                                size: 14,
                                color: Colors.grey.shade600,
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
          // Delete button
          // Positioned(
          //   top: 8,
          //   right: 8,
          //   child: GestureDetector(
          //     onTap: () {},
          //     child: Container(
          //       padding: EdgeInsets.all(4),
          //       decoration: BoxDecoration(
          //         color: Colors.red,
          //         shape: BoxShape.circle,
          //       ),
          //       child: Icon(Icons.close, size: 16, color: Colors.white),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('الإعدادات'),
      centerTitle: true,
      leading: IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: Stack(
            children: [
              Icon(Icons.notifications_outlined),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          onPressed: () {},
        ),
      ],
    ),
    body: Center(
      child: Container(
        constraints: BoxConstraints(maxWidth: 500),
        margin: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Settings Card
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _settingsItem(
                    context,
                    icon: Icons.school_outlined,
                    title: 'تعديل المعلومات الشخصية',
                    subtitle:
                        'غيّر اسمك، بريدك الإلكتروني أو رقم الهاتف بسهولة.',
                    isFirst: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => EditPersonalInfoPage(),
                        ),
                      );
                    },
                  ),
                  Divider(height: 1, indent: 16, endIndent: 16),
                  _settingsItem(
                    context,
                    icon: Icons.lock_outline,
                    title: 'تغيير كلمة المرور',
                    subtitle: 'حدّث كلمة السر الخاصة بك لحماية حسابك.',
                    isLast: true,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => ChangePasswordPage()),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Logout Button
            Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Show logout confirmation dialog
                    _showLogoutDialog(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'تسجيل الخروج',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'تسجيل الخروج من حسابك الحالي.',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  // Stub pages for navigation

  Widget _settingsItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    bool isFirst = false,
    bool isLast = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.vertical(
        top: isFirst ? Radius.circular(12) : Radius.zero,
        bottom: isLast ? Radius.circular(12) : Radius.zero,
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            // Icon on the right (for RTL)
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 24),
            ),
            SizedBox(width: 12),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.right,
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
            // Arrow on the left (for RTL)
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تسجيل الخروج', textAlign: TextAlign.right),
        content: Text(
          'هل أنت متأكد من تسجيل الخروج من حسابك؟',
          textAlign: TextAlign.right,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              // Perform logout
              Navigator.pop(context);
            },
            child: Text('تسجيل الخروج', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final backgroundColor = isDark ? const Color(0xFF121212) : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          color: textColor,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'المساعدة',
          style: TextStyle(
            fontFamily: 'Droid Arabic Kufi',
            fontSize: 18,
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // FAQ Section
              _buildExpansionTile(
                title: 'كيف أغير كلمة المرور؟',
                content:
                    'لتغيير كلمة المرور، انتقل إلى صفحة الإعدادات 🔑 ثم اختر "تغيير كلمة المرور". '
                    'أدخل كلمة المرور الحالية ثم الجديدة واضغط على زر "تحديث كلمة المرور". '
                    'إذا نسيت كلمة المرور، يمكنك استخدام خيار "نسيت كلمة المرور" لتعيين كلمة جديدة عبر بريدك الإلكتروني.',
                isDark: isDark,
              ),
              const SizedBox(height: 4),
              _buildExpansionTile(
                title: 'كيف أضيف درسًا جديدًا؟',
                content:
                    'يمكنك إضافة درس جديد من خلال صفحة "دروسي"، ثم النقر على زر "+" وإدخال تفاصيل الدرس.',
                isDark: isDark,
              ),
              const SizedBox(height: 4),
              _buildExpansionTile(
                title: 'كيف أشارك رابط الإحالة الخاص بي؟',
                content:
                    'اذهب إلى صفحة "الإحالات"، واضغط على "مشاركة رابط الإحالة" لنسخه أو مشاركته مباشرة.',
                isDark: isDark,
              ),
              const SizedBox(height: 4),
              _buildExpansionTile(
                title: 'كيف أسحب أرباحي؟',
                content:
                    'يمكنك سحب الأرباح من صفحة "الأرباح"، ثم النقر على "سحب الآن" وإدخال تفاصيل الحساب البنكي.',
                isDark: isDark,
              ),
              const SizedBox(height: 20),
              Divider(
                color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'تواصل معنا',
                    style: TextStyle(
                      fontFamily: 'Droid Arabic Kufi',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Contact form
              _buildTextField('الاسم الكامل', isDark),
              const SizedBox(height: 12),
              _buildTextField('الإيميل الخاص بك', isDark),
              const SizedBox(height: 12),
              _buildTextField('اكتب ماذا تريد', isDark, maxLines: 4),

              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.send, color: Colors.white),
                    label: Text(
                      'إرسال',
                      style: TextStyle(
                        fontFamily: 'Droid Arabic Kufi',
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExpansionTile({
    required String title,
    required String content,
    required bool isDark,
  }) {
    return Theme(
      data: ThemeData().copyWith(dividerColor: Colors.transparent),
      child: Card(
        color: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFFfffff),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          childrenPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          title: Text(
            title,
            style: TextStyle(
              fontFamily: 'Droid Arabic Kufi',
              fontSize: 14,
              color: isDark ? Colors.white : Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          iconColor: AppColor.primary,
          collapsedIconColor: AppColor.primary,
          children: [
            Text(
              content,
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontFamily: 'Droid Arabic Kufi',
                fontSize: 13,
                color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, bool isDark, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      textAlign: TextAlign.right,
      style: TextStyle(
        fontFamily: 'Droid Arabic Kufi',
        color: isDark ? Colors.white : Colors.black87,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontFamily: 'Droid Arabic Kufi',
          color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
          fontSize: 13,
        ),
        filled: true,
        fillColor: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF5F5F5),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class TermsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('الشروط والسياسات')),
    body: Center(child: Text('الشروط والسياسات')),
  );
}

class EditPersonalInfoPage extends StatefulWidget {
  @override
  _EditPersonalInfoPageState createState() => _EditPersonalInfoPageState();
}

class _EditPersonalInfoPageState extends State<EditPersonalInfoPage> {
  final TextEditingController _nameController = TextEditingController(
    text: 'بوصبيع رضا',
  );
  final TextEditingController _emailController = TextEditingController(
    text: 'ridha.work3@gmail.com',
  );
  final TextEditingController _phoneController = TextEditingController(
    text: '0781337782',
  );
  bool _saveChanges = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primaryColor = AppColor.primary;
    final backgroundColor = theme.scaffoldBackgroundColor;
    final textColor =
        theme.textTheme.bodyLarge?.color ??
        (isDark ? Colors.white : Colors.black);
    final fieldBorderColor = primaryColor;
    final fieldIconColor = theme.colorScheme.onSurface.withOpacity(0.6);
    final cardColor = theme.cardColor;
    final fadedTextColor = isDark ? Colors.grey[400] : Color(0xFF9CA3AF);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: backgroundColor,
        appBar: AppBar(
          backgroundColor: backgroundColor,
          elevation: 0,
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_forward, color: primaryColor),
            ),
          ],
          title: Text(
            'تعديل الحساب',
            style: TextStyle(
              color: textColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              children: [
                // Profile Image
                Stack(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        // ignore: deprecated_member_use
                        color: primaryColor,
                      ),
                      child: ClipOval(
                        child: Image.network(
                          'https://i.pravatar.cc/300',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.person,
                              size: 60,
                              color: textColor,
                            );
                          },
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          shape: BoxShape.circle,
                          border: Border.all(color: backgroundColor, width: 3),
                        ),
                        child: Icon(Icons.edit, color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 40),

                // Name Field
                _buildTextField(
                  controller: _nameController,
                  icon: Icons.person_outline,
                  borderColor: fieldBorderColor,
                  iconColor: fieldIconColor,
                  textColor: textColor,
                ),

                SizedBox(height: 16),

                // Email Field
                _buildTextField(
                  controller: _emailController,
                  icon: Icons.email_outlined,
                  borderColor: fieldBorderColor,
                  iconColor: fieldIconColor,
                  textColor: textColor,
                ),

                SizedBox(height: 16),

                // Phone Field
                _buildTextField(
                  controller: _phoneController,
                  icon: Icons.phone_outlined,
                  borderColor: fieldBorderColor,
                  iconColor: fieldIconColor,
                  textColor: textColor,
                ),

                SizedBox(height: 120),

                // Checkbox
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'تم حفظ التغييرات بنجاح',
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _saveChanges = !_saveChanges;
                        });
                      },
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: _saveChanges ? primaryColor : backgroundColor,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: primaryColor, width: 2),
                        ),
                        child: _saveChanges
                            ? Icon(Icons.check, color: Colors.white, size: 16)
                            : null,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 24),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // Handle save
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('تم حفظ التغييرات بنجاح'),
                          backgroundColor: primaryColor,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'حفظ التغييرات',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                // Footer Text
                Text(
                  'التحقق من البريد إذا تم تغييره',
                  style: TextStyle(color: fadedTextColor, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required IconData icon,
    required Color borderColor,
    required Color iconColor,
    required Color textColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.right,
        style: TextStyle(fontSize: 14, color: textColor),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: iconColor, size: 20),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}

class ChangePasswordPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('تغيير كلمة المرور')),
    body: Center(child: Text('صفحة تغيير كلمة المرور')),
  );
}
