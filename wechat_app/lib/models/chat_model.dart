class Chat {
  final String id;
  final String name;
  final String avatarUrl;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final List<Map<String, dynamic>> messages;

  Chat({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.messages,
  });
}

class ChatModel {
  static final List<Chat> chatList = [
    Chat(
      id: '1',
      name: '张三',
      avatarUrl: 'https://i.pravatar.cc/150?img=1',
      lastMessage: '晚上一起吃饭吗？',
      time: '20:30',
      unreadCount: 2,
      messages: [
        {'content': '你好，在吗？', 'isMe': false, 'time': '20:20'},
        {'content': '在的，什么事？', 'isMe': true, 'time': '20:25'},
        {'content': '晚上一起吃饭吗？', 'isMe': false, 'time': '20:30'},
      ],
    ),
    Chat(
      id: '2',
      name: '李四',
      avatarUrl: 'https://i.pravatar.cc/150?img=2',
      lastMessage: '好的，收到',
      time: '19:45',
      unreadCount: 0,
      messages: [
        {'content': '明天开会记得带资料', 'isMe': true, 'time': '19:40'},
        {'content': '好的，收到', 'isMe': false, 'time': '19:45'},
      ],
    ),
    Chat(
      id: '3',
      name: '王五',
      avatarUrl: 'https://i.pravatar.cc/150?img=3',
      lastMessage: '今天天气不错',
      time: '18:20',
      unreadCount: 5,
      messages: [
        {'content': '今天天气不错', 'isMe': false, 'time': '18:20'},
      ],
    ),
    Chat(
      id: '4',
      name: '赵六',
      avatarUrl: 'https://i.pravatar.cc/150?img=4',
      lastMessage: '周末有空吗？',
      time: '昨天',
      unreadCount: 1,
      messages: [
        {'content': '这周忙不忙？', 'isMe': true, 'time': '昨天'},
        {'content': '周末有空吗？', 'isMe': false, 'time': '昨天'},
      ],
    ),
    Chat(
      id: '5',
      name: '钱七',
      avatarUrl: 'https://i.pravatar.cc/150?img=5',
      lastMessage: '谢谢',
      time: '星期一',
      unreadCount: 0,
      messages: [
        {'content': '帮你买好了', 'isMe': true, 'time': '星期一'},
        {'content': '谢谢', 'isMe': false, 'time': '星期一'},
      ],
    ),
    Chat(
      id: '6',
      name: '孙八',
      avatarUrl: 'https://i.pravatar.cc/150?img=6',
      lastMessage: '好的',
      time: '星期一',
      unreadCount: 0,
      messages: [
        {'content': '今天加班', 'isMe': true, 'time': '星期一'},
        {'content': '好的', 'isMe': false, 'time': '星期一'},
      ],
    ),
  ];
}

class Contact {
  final String id;
  final String name;
  final String avatarUrl;
  final String letter;

  Contact({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.letter,
  });
}

class ContactModel {
  static final List<Contact> contacts = [
    Contact(
      id: '1',
      name: '张三',
      avatarUrl: 'https://i.pravatar.cc/150?img=1',
      letter: 'Z',
    ),
    Contact(
      id: '2',
      name: '李四',
      avatarUrl: 'https://i.pravatar.cc/150?img=2',
      letter: 'L',
    ),
    Contact(
      id: '3',
      name: '王五',
      avatarUrl: 'https://i.pravatar.cc/150?img=3',
      letter: 'W',
    ),
    Contact(
      id: '4',
      name: '赵六',
      avatarUrl: 'https://i.pravatar.cc/150?img=4',
      letter: 'Z',
    ),
    Contact(
      id: '5',
      name: '钱七',
      avatarUrl: 'https://i.pravatar.cc/150?img=5',
      letter: 'Q',
    ),
    Contact(
      id: '6',
      name: '孙八',
      avatarUrl: 'https://i.pravatar.cc/150?img=6',
      letter: 'S',
    ),
    Contact(
      id: '7',
      name: '周九',
      avatarUrl: 'https://i.pravatar.cc/150?img=7',
      letter: 'Z',
    ),
    Contact(
      id: '8',
      name: '吴十',
      avatarUrl: 'https://i.pravatar.cc/150?img=8',
      letter: 'W',
    ),
    Contact(
      id: '9',
      name: '郑十一',
      avatarUrl: 'https://i.pravatar.cc/150?img=9',
      letter: 'Z',
    ),
    Contact(
      id: '10',
      name: '陈十二',
      avatarUrl: 'https://i.pravatar.cc/150?img=10',
      letter: 'C',
    ),
    Contact(
      id: '11',
      name: '刘十三',
      avatarUrl: 'https://i.pravatar.cc/150?img=11',
      letter: 'L',
    ),
    Contact(
      id: '12',
      name: '杨十四',
      avatarUrl: 'https://i.pravatar.cc/150?img=12',
      letter: 'Y',
    ),
  ];
}
