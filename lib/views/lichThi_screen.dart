import 'package:flutter/material.dart';

class LichthiScreen extends StatelessWidget {
  const LichthiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Lịch thi",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Lịch thi",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Thông tin chi tiết về các kỳ thi sắp tới.",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),

          _examItem(
            day: "15",
            month: "THÁNG 6",
            subject: "Cấu trúc Dữ liệu & Giải thuật",
            time: "08:00",
            duration: "90 phút",
            room: "HALL-A",
            done: true,
          ),
          _examItem(
            day: "18",
            month: "THÁNG 6",
            subject: "Cơ sở Dữ liệu",
            time: "13:30",
            duration: "60 phút",
            room: "301-B1",
            done: true,
          ),
          _examItem(
            day: "20",
            month: "THÁNG 6",
            subject: "Tiếng Anh Chuyên ngành 1",
            time: "09:00",
            duration: "60 phút",
            room: "402-C1",
            done: true,
          ),
        ],
      ),
    );
  }

  // 📄 Item lịch thi
  Widget _examItem({
    required String day,
    required String month,
    required String subject,
    required String time,
    required String duration,
    required String room,
    required bool done,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 📅 Ngày thi
          Column(
            children: [
              Text(
                day,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              Text(
                month,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),

          // 📘 Thông tin môn
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Colors.blue),
                    const SizedBox(width: 4),
                    Text("$time ($duration)"),
                    const SizedBox(width: 16),
                    const Icon(Icons.location_on,
                        size: 16, color: Colors.blue),
                    const SizedBox(width: 4),
                    Text("Phòng: $room"),
                  ],
                ),
              ],
            ),
          ),

          // ✅ Trạng thái
          if (done)
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Đã thi",
                style: TextStyle(fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }
}
