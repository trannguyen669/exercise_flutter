import '../models/chat.dart';
import '../models/message.dart';

class MockData {
  static List<Chat> getChats() {
    return [
      Chat(
        id: '1',
        name: 'Nguyễn Văn A',
        avatarUrl: 'https://i.pravatar.cc/150?img=12',
        lastMessage: 'Hẹn gặp bạn lúc 3 giờ nhé!',
        lastMessageTime: DateTime.now().subtract(const Duration(minutes: 5)),
        unreadCount: 2,
        isOnline: true,
        messages: _getMessagesForChat1(),
      ),
      Chat(
        id: '2',
        name: 'Trần Thị B',
        avatarUrl: 'https://i.pravatar.cc/150?img=45',
        lastMessage: 'Cảm ơn bạn nhiều!',
        lastMessageTime: DateTime.now().subtract(const Duration(hours: 1)),
        unreadCount: 0,
        isOnline: true,
        messages: _getMessagesForChat2(),
      ),
      Chat(
        id: '3',
        name: 'Lê Văn C',
        avatarUrl: 'https://i.pravatar.cc/150?img=33',
        lastMessage: 'Đã gửi file cho bạn',
        lastMessageTime: DateTime.now().subtract(const Duration(hours: 3)),
        unreadCount: 5,
        isOnline: false,
        messages: _getMessagesForChat3(),
      ),
      Chat(
        id: '4',
        name: 'Phạm Thị D',
        avatarUrl: 'https://i.pravatar.cc/150?img=20',
        lastMessage: 'Ok, tôi sẽ check lại',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 1)),
        unreadCount: 0,
        isOnline: false,
        messages: [],
      ),
      Chat(
        id: '5',
        name: 'Hoàng Văn E',
        avatarUrl: 'https://i.pravatar.cc/150?img=68',
        lastMessage: 'Chúc mừng sinh nhật! 🎉',
        lastMessageTime: DateTime.now().subtract(const Duration(days: 2)),
        unreadCount: 0,
        isOnline: true,
        messages: [],
      ),
    ];
  }

  static List<Message> _getMessagesForChat1() {
    return [
      Message(
        id: '1',
        text: 'Chào bạn!',
        isSentByMe: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        status: MessageStatus.read,
      ),
      Message(
        id: '2',
        text: 'Chào! Bạn khỏe không?',
        isSentByMe: true,
        timestamp: DateTime.now().subtract(
          const Duration(hours: 2, minutes: 1),
        ),
        status: MessageStatus.read,
      ),
      Message(
        id: '3',
        text: 'Mình khỏe, cảm ơn bạn. Hôm nay bạn rảnh không?',
        isSentByMe: false,
        timestamp: DateTime.now().subtract(
          const Duration(hours: 1, minutes: 55),
        ),
        status: MessageStatus.read,
      ),
      Message(
        id: '4',
        text: 'Có đấy, bạn có kế hoạch gì không?',
        isSentByMe: true,
        timestamp: DateTime.now().subtract(
          const Duration(hours: 1, minutes: 50),
        ),
        status: MessageStatus.read,
      ),
      Message(
        id: '5',
        text: 'Mình định đi cà phê chiều nay, bạn có muốn đi cùng không?',
        isSentByMe: false,
        timestamp: DateTime.now().subtract(
          const Duration(hours: 1, minutes: 45),
        ),
        status: MessageStatus.read,
      ),
      Message(
        id: '6',
        text: 'Được đấy! Mấy giờ thì tiện?',
        isSentByMe: true,
        timestamp: DateTime.now().subtract(
          const Duration(hours: 1, minutes: 40),
        ),
        status: MessageStatus.read,
      ),
      Message(
        id: '7',
        text: 'Khoảng 3 giờ chiều được không?',
        isSentByMe: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
        status: MessageStatus.read,
      ),
      Message(
        id: '8',
        text: 'Perfect! Gặp bạn lúc đó nhé 😊',
        isSentByMe: true,
        timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
        status: MessageStatus.delivered,
      ),
      Message(
        id: '9',
        text: 'Hẹn gặp bạn lúc 3 giờ nhé!',
        isSentByMe: false,
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        status: MessageStatus.sent,
      ),
    ];
  }

  static List<Message> _getMessagesForChat2() {
    return [
      Message(
        id: '1',
        text: 'File bạn gửi rất hữu ích',
        isSentByMe: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        status: MessageStatus.read,
      ),
      Message(
        id: '2',
        text: 'Không có gì, nếu cần gì thì nhắn mình nhé',
        isSentByMe: true,
        timestamp: DateTime.now().subtract(
          const Duration(hours: 1, minutes: 30),
        ),
        status: MessageStatus.read,
      ),
      Message(
        id: '3',
        text: 'Cảm ơn bạn nhiều!',
        isSentByMe: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        status: MessageStatus.read,
      ),
    ];
  }

  static List<Message> _getMessagesForChat3() {
    return [
      Message(
        id: '1',
        text: 'Bạn có thời gian xem file không?',
        isSentByMe: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 4)),
        status: MessageStatus.read,
      ),
      Message(
        id: '2',
        text: 'Được, mình sẽ xem ngay',
        isSentByMe: true,
        timestamp: DateTime.now().subtract(
          const Duration(hours: 3, minutes: 30),
        ),
        status: MessageStatus.read,
      ),
      Message(
        id: '3',
        text: 'Đã gửi file cho bạn',
        isSentByMe: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        status: MessageStatus.read,
      ),
    ];
  }
}
