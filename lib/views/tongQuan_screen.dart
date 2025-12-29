import 'package:flutter/material.dart';
import 'package:vhuportal_flutter/core/app_colors.dart';
import 'package:vhuportal_flutter/core/app_fonts.dart';
import 'package:vhuportal_flutter/core/app_spaces.dart';

class TongQuanScreen extends StatelessWidget {
  const TongQuanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),

      /// APP BAR
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFF2F4F7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Tìm kiếm...',
              prefixIcon: Icon(Icons.search),
              border: InputBorder.none,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      /// BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// GREETING
            Text(
              'Xin chào, A! 👋',
              style: AppFonts.display_36_bold,
            ),
            const SizedBox(height: 6),
            Text(
              'Dưới đây là tổng quan tình hình học tập của bạn trong học kỳ này.',
              style: AppFonts.fontbnt.copyWith(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            /// INFO GRID (2x2)
            GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 0.9,
              children: const [
                _InfoCard(
                  title: 'GPA Tích lũy',
                  value: '3.45',
                  sub: '+0.15 so với kỳ trước',
                  icon: Icons.trending_up,
                  color: Colors.green,
                ),
                _InfoCard(
                  title: 'Số tín chỉ',
                  value: '8',
                  sub: '3 môn học',
                  icon: Icons.book,
                  color: Colors.blue,
                ),
                _InfoCard(
                  title: 'Kỳ thi sắp tới',
                  value: '3',
                  sub: '15/06/2024',
                  icon: Icons.schedule,
                  color: Colors.orange,
                ),
                _InfoCard(
                  title: 'Thông báo',
                  value: '2',
                  sub: 'Cần chú ý',
                  icon: Icons.notifications,
                  color: Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// SCHEDULE
            _sectionTitle('Thời khóa biểu hôm nay'),
            _scheduleItem(
              title: 'Nhập môn Lập trình',
              time: '08:00 - 10:00 • 301-A2',
              tag: 'Lý thuyết',
              tagColor: Colors.blue,
            ),
            const SizedBox(height: 12),
            _scheduleItem(
              title: 'Tiếng Anh Chuyên ngành 1',
              time: '13:00 - 15:00 • 502-C1',
              tag: 'Thực hành',
              tagColor: Colors.black,
            ),

            const SizedBox(height: 24),

            /// ASSISTANT
            _sectionTitle('Trợ lý ảo Sinh viên'),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: _box(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Có thắc mắc? Hãy hỏi ngay để được giải đáp tức thì.',
                    style: AppFonts.fontbnt.copyWith(color: Colors.grey),
                  ),
                  const SizedBox(height: 12),
                  _hint('Lịch thi môn CSDL là khi nào?'),
                  const SizedBox(height: 8),
                  _hint('GPA kỳ này của mình là bao nhiêu?'),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.color_1,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Trò chuyện ngay'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ================== WIDGETS ==================

class _InfoCard extends StatelessWidget {
  final String title, value, sub;
  final IconData icon;
  final Color color;

  const _InfoCard({
    required this.title,
    required this.value,
    required this.sub,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: _box(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 8),
          Text(title, style: AppFonts.fontbnt),
          const SizedBox(height: 4),
          Text(value, style: AppFonts.display_36_bold),
          Text(sub,
              style: AppFonts.fontbnt.copyWith(color: Colors.grey)),
        ],
      ),
    );
  }
}

Widget _scheduleItem({
  required String title,
  required String time,
  required String tag,
  required Color tagColor,
}) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: _box(),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppFonts.fontbnt),
            const SizedBox(height: 4),
            Text(time,
                style: AppFonts.fontbnt.copyWith(color: Colors.grey)),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: tagColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(tag,
              style:
              TextStyle(color: tagColor, fontWeight: FontWeight.w600)),
        ),
      ],
    ),
  );
}

Widget _sectionTitle(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(text, style: AppFonts.fontbnt),
  );
}

Widget _hint(String text) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text('"$text"',
        style: AppFonts.fontbnt.copyWith(color: Colors.grey)),
  );
}

BoxDecoration _box() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );
}
