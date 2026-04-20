class ChatMessage {
  final String senderName;
  final String message;
  final String time;
  final bool isMe;
  final int unreadCount;

  ChatMessage({
    required this.senderName,
    required this.message,
    required this.time,
    required this.isMe,
    this.unreadCount = 0,
  });
}

class MockChats {
  static List<ChatMessage> get conversations => List.generate(5, (i) =>
    ChatMessage(
      senderName: 'David Peter',
      message: i.isEven ? 'Hi, good morning' : 'I want to rent a car...',
      time: '9:00 PM',
      isMe: false,
      unreadCount: i == 0 ? 2 : (i == 2 ? 1 : 0),
    ),
  );

  static List<ChatMessage> get messages => [
    ChatMessage(senderName: 'David Peter', message: 'Lorem ipsum is simply dummy text of the printing and typesetting industry', time: '7:19 PM', isMe: false),
    ChatMessage(senderName: 'Me', message: 'Lorem ipsum is simply dummy text', time: '7:20 PM', isMe: true),
    ChatMessage(senderName: 'David Peter', message: 'Lorem ipsum is simply dummy text of the printing and typesetting industry', time: '7:20 PM', isMe: false),
    ChatMessage(senderName: 'Me', message: 'Lorem ipsum is simply dummy text', time: '7:29 PM', isMe: true),
    ChatMessage(senderName: 'David Peter', message: 'Lorem ipsum is simply dummy text of the printing and typesetting industry', time: '7:29 PM', isMe: false),
  ];
}
