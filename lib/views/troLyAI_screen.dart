import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Để hiển thị thời gian thực (nếu chưa có chạy: flutter pub add intl)

class TrolyaiScreen extends StatefulWidget {
  const TrolyaiScreen({super.key});

  @override
  State<TrolyaiScreen> createState() => _TrolyaiScreenState();
}

class _TrolyaiScreenState extends State<TrolyaiScreen> {
  final TextEditingController _controller = TextEditingController();

  // 2. Danh sách lưu trữ các tin nhắn (Mỗi tin nhắn là một Map)
  final List<Map<String, dynamic>> _messages = [
    {
      "text": "Xin chào Nguyễn Văn A! Mình là trợ lý AI của bạn. Bạn cần giúp gì về điểm số, lịch học hay lịch thi hôm nay?",
      "isBot": true,
      "time": "12:13 AM"
    },
  ];

  // 3. Hàm xử lý khi ấn nút gửi
  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return; // Không gửi nếu để trống

    setState(() {
      // Thêm tin nhắn của người dùng vào danh sách
      _messages.add({
        "text": _controller.text,
        "isBot": false,
        "time": DateFormat('hh:mm a').format(DateTime.now()),
      });

      String userText = _controller.text;
      _controller.clear(); // Xóa chữ trong ô nhập sau khi gửi

      // Giả lập AI phản hồi sau 1 giây
      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          _messages.add({
            "text": "Tôi đã nhận được câu hỏi: '$userText'. Tôi đang xử lý dữ liệu cho bạn...",
            "isBot": true,
            "time": DateFormat('hh:mm a').format(DateTime.now()),
          });
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.auto_awesome, color: Colors.blueAccent),
            const SizedBox(width: 8),
            const Text(
              "Trợ lý AI",
              style: TextStyle(color: Color(0xFF1A237E), fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.tune, size: 18),
            label: const Text("Cấu hình"),
            style: OutlinedButton.styleFrom(foregroundColor: Colors.black87),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text("Hỏi đáp tự động về thông tin học tập của bạn.",
                  style: TextStyle(color: Colors.grey)),
            ),
          ),

          // Khu vực hiển thị tin nhắn (Dùng ListView.builder để tự động cập nhật)
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final msg = _messages[index];
                  return _buildChatBubble(msg["text"], msg["isBot"], msg["time"]);
                },
              ),
            ),
          ),

          // Thanh nhập liệu
          _buildInputSection(),
        ],
      ),
    );
  }

  // Widget bong bóng chat (Tự động đổi bên User/Bot)
  Widget _buildChatBubble(String text, bool isBot, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        mainAxisAlignment: isBot ? MainAxisAlignment.start : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isBot) ...[
            const CircleAvatar(
              backgroundColor: Colors.blueAccent,
              child: Text("AI", style: TextStyle(color: Colors.white, fontSize: 12)),
            ),
            const SizedBox(width: 12),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isBot ? const Color(0xFFF1F4F9) : Colors.blueAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: isBot ? null : Border.all(color: Colors.blueAccent.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: isBot ? CrossAxisAlignment.start : CrossAxisAlignment.end,
                children: [
                  Text(text, style: const TextStyle(fontSize: 15, height: 1.4)),
                  const SizedBox(height: 8),
                  Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ),
          ),
          if (!isBot) ...[
            const SizedBox(width: 12),
            const CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInputSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller, // Gán controller vào đây
              onSubmitted: (_) => _sendMessage(), // Gửi khi nhấn Enter trên bàn phím
              decoration: InputDecoration(
                hintText: "Nhập câu hỏi của bạn...",
                filled: true,
                fillColor: const Color(0xFFF8F9FA),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.blueAccent),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF4C5BB7),
              borderRadius: BorderRadius.circular(8),
            ),
            child: IconButton(
              icon: const Icon(Icons.send_rounded, color: Colors.white),
              onPressed: _sendMessage, // Gọi hàm gửi tin nhắn
            ),
          ),
        ],
      ),
    );
  }
}