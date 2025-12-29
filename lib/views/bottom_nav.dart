
import 'package:flutter/material.dart';
import 'package:vhuportal_flutter/views/lichHoc_screen.dart';
import 'package:vhuportal_flutter/views/lichThi_screen.dart';
import 'package:vhuportal_flutter/views/tongQuan_screen.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:vhuportal_flutter/views/traCuuDiem_screen.dart';
import 'package:vhuportal_flutter/views/troLyAI_screen.dart';
class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottombarState();
}

class _BottombarState extends State<BottomNav> {
  int itemIndex = 0;

  final List<String> labels = ["Trang chủ", "Tra cứu","Lịch học","Lịch thi", "Trợ lí AI"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: itemIndex,
        children: const [
       TongQuanScreen(),
          TracuudiemScreen(),
          LichhocScreen(),
          LichthiScreen(),
          TrolyaiScreen(),
          // TongQuanScreen(),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 👉 Thanh cong chỉ có icon thôi
          CurvedNavigationBar(
            height: 50,
            color: Colors.lightBlueAccent,
            backgroundColor: Colors.transparent,
            animationDuration: const Duration(milliseconds: 300),
            onTap: (index) {
              setState(() {
                itemIndex = index;
              });
            },
            items: const [
              Icon(Icons.home, color: Colors.white),
              Icon(Icons.confirmation_num, color: Colors.white),
              Icon(Icons.calendar_month , color: Colors.white),
              Icon(Icons.timer_sharp, color: Colors.white),
              Icon(Icons.smart_toy_rounded, color: Colors.white),
            ],
          ),

          // 👉 Chữ có nền xanh ở dưới
          Container(
            width: double.infinity,
            color: Colors.lightBlueAccent, // 👈 nền xanh nhẹ
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(5, (index) {
                final isSelected = itemIndex == index;
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),

                decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.lightBlueAccent.withOpacity(0.4)
                        : Colors.transparent, // tab đang chọn đậm hơn
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    labels[index],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight:
                      isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected
                          ? Colors.blue.shade900
                          : Colors.grey.shade700,
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
