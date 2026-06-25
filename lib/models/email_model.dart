class EmailModel {
  final String id;
  final String sender;
  final String senderInitial;
  final String subject;
  final String preview;
  final String date;
  final int? unreadCount;
  final bool isStarred;
  final String avatarColor;
  final String emailContent;
  final String fullSubject;
  final bool useGenericAvatar;

  EmailModel({
    required this.id,
    required this.sender,
    required this.senderInitial,
    required this.subject,
    required this.preview,
    required this.date,
    this.unreadCount,
    this.isStarred = false,
    required this.avatarColor,
    this.emailContent = '',
    this.fullSubject = '',
    this.useGenericAvatar = false,
  });
}
