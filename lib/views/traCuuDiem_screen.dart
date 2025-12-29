import 'package:flutter/material.dart';
import 'package:vhuportal_flutter/core/app_colors.dart';
import 'package:vhuportal_flutter/core/app_fonts.dart';

class TracuudiemScreen extends StatelessWidget {
  const TracuudiemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Kết quả học tập'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Theo dõi điểm số và tiến độ học tập của bạn.',
              style: AppFonts.fontbnt.copyWith(color: Colors.grey),
            ),

            const SizedBox(height: 16),

            /// FILTER TABS
            Row(
              children: const [
                _FilterChip(text: 'Tất cả', selected: true),
                SizedBox(width: 8),
                _FilterChip(text: 'Học kỳ này'),
                SizedBox(width: 8),
                _FilterChip(text: 'Lịch sử'),
              ],
            ),

            const SizedBox(height: 20),

            /// LIST
            _monHocCard(
              maHP: 'INT101',
              ten: 'Nhập môn Lập trình',
              tinChi: 3,
              kyHoc: '2023-1',
              diem: '8.5',
              trangThai: 'Hoàn thành',
              hoanThanh: true,
            ),
            _monHocCard(
              maHP: 'MAT101',
              ten: 'Giải tích 1',
              tinChi: 4,
              kyHoc: '2023-1',
              diem: '7.0',
              trangThai: 'Hoàn thành',
              hoanThanh: true,
            ),
            _monHocCard(
              maHP: 'INT201',
              ten: 'Cấu trúc Dữ liệu & Giải thuật',
              tinChi: 3,
              kyHoc: '2023-2',
              diem: '-',
              trangThai: 'Đang học',
              hoanThanh: false,
            ),
            _monHocCard(
              maHP: 'INT202',
              ten: 'Cơ sở Dữ liệu',
              tinChi: 3,
              kyHoc: '2023-2',
              diem: '-',
              trangThai: 'Đang học',
              hoanThanh: false,
            ),
            _monHocCard(
              maHP: 'ENG101',
              ten: 'Tiếng Anh Chuyên ngành 1',
              tinChi: 2,
              kyHoc: '2023-2',
              diem: '-',
              trangThai: 'Đang học',
              hoanThanh: false,
            ),
          ],
        ),
      ),
    );
  }

  /// ================= CARD =================
  Widget _monHocCard({
    required String maHP,
    required String ten,
    required int tinChi,
    required String kyHoc,
    required String diem,
    required String trangThai,
    required bool hoanThanh,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TOP
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(maHP, style: AppFonts.fontbnt),
              _statusChip(trangThai, hoanThanh),
            ],
          ),

          const SizedBox(height: 6),

          Text(
            ten,
            style: AppFonts.fontbnt.copyWith(fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 12),

          /// INFO
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoItem('Tín chỉ', tinChi.toString()),
              _infoItem('Kỳ học', kyHoc),
              _infoItem(
                'Điểm',
                diem,
                highlight: hoanThanh,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoItem(String label, String value, {bool highlight = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: AppFonts.fontbnt.copyWith(color: Colors.grey)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: highlight
                ? Colors.green.withOpacity(0.15)
                : Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: highlight ? Colors.green : Colors.black,
            ),
          ),
        ),
      ],
    );
  }

  Widget _statusChip(String text, bool done) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: done
            ? Colors.blue.withOpacity(0.15)
            : Colors.grey.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: done ? Colors.blue : Colors.grey,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// ================= FILTER CHIP =================
class _FilterChip extends StatelessWidget {
  final String text;
  final bool selected;

  const _FilterChip({
    required this.text,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.blue : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : Colors.blue,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
