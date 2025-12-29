import 'package:flutter/material.dart';

class LichhocScreen extends StatelessWidget {
  const LichhocScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Lịch học",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildWeekSelector(),
          Expanded(
            child: ListView(
              children: [
                _buildDayItem(
                  day: "Thứ 2",
                  time: "13:00 - 15:00",
                  subject: "Tiếng Anh Chuyên ngành 1",
                  room: "502-C1",
                  teacher: "Cô Sarah Johnson",
                  code: "ENG101",
                ),
                _buildDayItem(
                  day: "Thứ 3",
                  time: "08:00 - 10:00",
                  subject: "Cấu trúc Dữ liệu & Giải thuật",
                  room: "302-A2",
                  teacher: "TS. Trần Văn D",
                  code: "INT201",
                ),
                _buildEmptyDay("Thứ 4"),
                _buildDayItem(
                  day: "Thứ 5",
                  time: "08:00 - 10:00",
                  subject: "Cấu trúc Dữ liệu & Giải thuật",
                  room: "LAB-02",
                  teacher: "TS. Trần Văn D",
                  code: "INT201",
                ),
                _buildDayItem(
                  day: "Thứ 6",
                  time: "13:00 - 16:00",
                  subject: "Cơ sở Dữ liệu",
                  room: "201-B1",
                  teacher: "ThS. Nguyễn Thị E",
                  code: "INT202",
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // 🔍 Search bar
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Tìm kiếm...",
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // 📅 Chọn tuần
  Widget _buildWeekSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.chevron_left),
          Row(
            children: const [
              Icon(Icons.calendar_today, size: 18),
              SizedBox(width: 8),
              Text("22/12 - 28/12/2025"),
            ],
          ),
          TextButton(
            onPressed: () {},
            child: const Text("Hôm nay"),
          ),
        ],
      ),
    );
  }

  // 📚 Có lịch học
  Widget _buildDayItem({
    required String day,
    required String time,
    required String subject,
    required String room,
    required String teacher,
    required String code,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(
              day,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 16),
                        const SizedBox(width: 6),
                        Text(time),
                        const Spacer(),
                        Chip(label: Text(code)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subject,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 16),
                        const SizedBox(width: 4),
                        Text(room),
                        const SizedBox(width: 12),
                        const Icon(Icons.person, size: 16),
                        const SizedBox(width: 4),
                        Expanded(child: Text(teacher)),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ❌ Không có lịch
  Widget _buildEmptyDay(String day) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            child: Text(
              day,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const Expanded(
            child: Text(
              "Không có lịch học",
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
