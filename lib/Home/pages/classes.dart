import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:google_fonts/google_fonts.dart';
import 'create_class.dart';

// Riverpod Providers
final filterProvider = StateProvider<String>((ref) => 'الكل');

final sectionsProvider = StateProvider<List<Section>>((ref) {
  return [
    Section(
      name: 'قسم 3 متوسط',
      students: 27,
      updatedDate: 'أمس في 12 آب 2025',
      tag: 'رياضيات',
      status: SectionStatus.active,
    ),
    Section(
      name: 'قسم 3 متوسط',
      students: 27,
      updatedDate: 'أمس في 12 آب 2025',
      tag: 'رياضيات',
      status: SectionStatus.active,
    ),
    Section(
      name: 'قسم 3 متوسط',
      students: 27,
      updatedDate: 'أمس في 12 آب 2025',
      tag: 'رياضيات',
      status: SectionStatus.inactive,
    ),
    Section(
      name: 'قسم 3 متوسط',
      students: 27,
      updatedDate: 'أمس في 12 آب 2025',
      tag: 'رياضيات',
      status: SectionStatus.active,
    ),
    Section(
      name: 'قسم 3 متوسط',
      students: 27,
      updatedDate: 'أمس في 12 آب 2025',
      tag: 'رياضيات',
      status: SectionStatus.waiting,
    ),
    Section(
      name: 'قسم 3 متوسط',
      students: 27,
      updatedDate: 'أمس في 12 آب 2025',
      tag: 'رياضيات',
      status: SectionStatus.active,
    ),
  ];
});

enum SectionStatus { active, inactive, waiting }

class Section {
  final String name;
  final int students;
  final String updatedDate;
  final String tag;
  final SectionStatus status;

  Section({
    required this.name,
    required this.students,
    required this.updatedDate,
    required this.tag,
    required this.status,
  });
}

class Classes extends ConsumerStatefulWidget {
  const Classes({super.key});

  @override
  ConsumerState<Classes> createState() => _ClassesState();
}

class _ClassesState extends ConsumerState<Classes> {
  @override
  Widget build(BuildContext context) {
    final selectedFilter = ref.watch(filterProvider);
    final sections = ref.watch(sectionsProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'أقسامي',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
            fontFamily: 'Droid Arabic Kufi',
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFF2563EB), width: 2),
              ),
              child: TextField(
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText: 'ابحث عن درس معين بسرعة',
                  hintStyle: TextStyle(
                    color: const Color(0xFFAAAAAA),
                    fontSize: 14,
                    fontFamily: 'Droid Arabic Kufi',
                  ),
                  border: InputBorder.none,
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF2563EB),
                  ),
                  suffixIcon: const Icon(Icons.close, color: Color(0xFF2563EB)),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
          // Filter Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Row(
                children: [
                  _buildFilterChip(
                    context,
                    ref,
                    'مغلق',
                    selectedFilter == 'مغلق',
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    context,
                    ref,
                    'قيد المراجعة',
                    selectedFilter == 'قيد المراجعة',
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    context,
                    ref,
                    'نشط',
                    selectedFilter == 'نشط',
                  ),
                  const SizedBox(width: 8),
                  _buildFilterChip(
                    context,
                    ref,
                    'الكل',
                    selectedFilter == 'الكل',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Sections Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                mainAxisExtent: 170,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: sections.where((section) {
                switch (selectedFilter) {
                  case 'الكل':
                    return true;
                  case 'مغلق':
                    return section.status == SectionStatus.inactive;
                  case 'نشط':
                    return section.status == SectionStatus.active;
                  case 'قيد المراجعة':
                    return section.status == SectionStatus.waiting;
                  default:
                    return true;
                }
              }).length,
              itemBuilder: (context, index) {
                final filteredSections = sections.where((section) {
                  switch (selectedFilter) {
                    case 'الكل':
                      return true;
                    case 'مغلق':
                      return section.status == SectionStatus.inactive;
                    case 'نشط':
                      return section.status == SectionStatus.active;
                    case 'قيد المراجعة':
                      return section.status == SectionStatus.waiting;
                    default:
                      return true;
                  }
                }).toList();
                return _buildSectionCard(filteredSections[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateClassPage()),
          );
        },
        backgroundColor: const Color(0xFF2563EB),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context,
    WidgetRef ref,
    String label,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () => ref.read(filterProvider.notifier).state = label,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2563EB) : const Color(0xFFE0E7FF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: isSelected ? Colors.white : const Color(0xFF2563EB),
            fontWeight: FontWeight.w500,
            fontFamily: 'Droid Arabic Kufi',
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard(Section section) {
    Color statusColor;
    String statusText;
    IconData statusIcon;

    switch (section.status) {
      case SectionStatus.active:
        statusColor = const Color(0xFF10B981);
        statusText = 'نشط';
        statusIcon = Icons.check_circle;
        break;
      case SectionStatus.inactive:
        statusColor = const Color(0xFFEF4444);
        statusText = 'مغلق';
        statusIcon = Icons.lock;
        break;
      case SectionStatus.waiting:
        statusColor = const Color(0xFFF59E0B);
        statusText = 'قيد الانتظار';
        statusIcon = Icons.schedule;
        break;
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Tag
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  flex: 1,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDEF0FF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      section.tag,
                      style: TextStyle(
                        color: const Color(0xFF2563EB),
                        fontSize: 11,
                        fontFamily: 'Droid Arabic Kufi',
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Flexible(
                  flex: 2,
                  child: Text(
                    section.name,
                    textDirection: TextDirection.rtl,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Droid Arabic Kufi',
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Section Name
            const SizedBox(height: 6),
            // Students Count
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '${section.students} طالب',
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color(0xFF666666),
                    fontFamily: 'Droid Arabic Kufi',
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.people, size: 16, color: Color(0xFF666666)),
              ],
            ),
            const SizedBox(height: 4),
            // Updated Date
            Text(
              section.updatedDate,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: 11,
                color: const Color(0xFF999999),
                fontFamily: 'Droid Arabic Kufi',
              ),
            ),
            const SizedBox(height: 10),
            // Status and Button Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Flexible(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    child: Text(
                      'إدارة القسم',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontFamily: 'Droid Arabic Kufi',
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                // Status
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          statusText,
                          style: TextStyle(
                            fontSize: 12,
                            color: statusColor,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Droid Arabic Kufi',
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      const SizedBox(width: 2),
                      Icon(statusIcon, size: 16, color: statusColor),
                    ],
                  ),
                ),

                // Action Button
              ],
            ),
          ],
        ),
      ),
    );
  }
}
