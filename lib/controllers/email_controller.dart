import 'package:get/get.dart';
import '../models/email_model.dart';

class EmailController extends GetxController {
  var emails = <EmailModel>[].obs;
  var selectedEmail = Rxn<EmailModel>();
  var isLoading = false.obs;

  final List<Map<String, dynamic>> fakeJsonData = [
    {
      "id": "1",
      "sender": "no-reply",
      "senderInitial": "N",
      "subject": "Meezan Mobile Application Login Alert",
      "preview": "Dear Customer, You have successfully lo...",
      "date": "Jun 5",
      "unreadCount": 14,
      "isStarred": false,
      "avatarColor": "#8EA5AD",
      "emailContent": "",
      "fullSubject": "Meezan Mobile Application Login Alert"
    },
    {
      "id": "2",
      "sender": "Faysal Bank",
      "senderInitial": "F",
      "subject": "Faysal Bank - Scheduled Maintenance A...",
      "preview": "{[||363657580]}",
      "date": "Jun 5",
      "unreadCount": null,
      "isStarred": false,
      "avatarColor": "#FF8A65",
      "emailContent":
          "Dear Valued Customer,\n\nWe hope this message finds you well.\n\nWe would like to inform you that your Personal Finance facility has been dismissed due to exceeding the outstanding limit on your account.\n\nFor further details and more information regarding this matter, we kindly request you to contact our helpline at your earliest convenience.\n\n Helpline: 111-06-06-06\n\nWe appreciate your relationship with Faysal Bank and remain committed to serving you.\n\nWarm Regards,\nFaysal Bank Limited\nCustomer Services",
      "fullSubject": "Important Notice: Your Personal Finance Account"
    },
    {
      "id": "3",
      "sender": "noreply",
      "senderInitial": "N",
      "subject": "Tasdeeq App - new device signed in",
      "preview": "Dear User, A new device signed into your...",
      "date": "Jun 2",
      "unreadCount": null,
      "isStarred": false,
      "avatarColor": "#8EA5AD",
      "emailContent": "",
      "fullSubject": "Tasdeeq App - new device signed in"
    },
    {
      "id": "4",
      "sender": "noreply",
      "senderInitial": "N",
      "subject": "Tasdeeq Mobile App OTP",
      "preview": "Dear User, Your OTP (One-Time PIN) for T...",
      "date": "Jun 1",
      "unreadCount": 2,
      "isStarred": false,
      "avatarColor": "#8EA5AD",
      "emailContent": "",
      "fullSubject": "Tasdeeq8EA5AD Mobile App OTP"
    },
    {
      "id": "5",
      "sender": "Telegram",
      "senderInitial": "T",
      "subject": "Your Recovery Code - 481523",
      "preview": "Your code is: 481523. Use it to disable yo...",
      "date": "May 29",
      "unreadCount": null,
      "isStarred": false,
      "useGenericAvatar": true,
      "avatarColor": "#9BA0A6",
      "emailContent": "",
      "fullSubject": "Your Recovery Code - 481523"
    },
    {
      "id": "6",
      "sender": "ibanking",
      "senderInitial": "I",
      "subject": "Bank Alfalah 3D Secure - One Time Pass...",
      "preview": "Dear Customer, 198266 is yo...",
      "date": "May 25",
      "unreadCount": 2,
      "isStarred": false,
      "useGenericAvatar": true,
      "avatarColor": "#9BA0A6",
      "emailContent": "",
      "fullSubject": "Bank Alfalah 3D Secure - One Time Password"
    },
    {
      "id": "7",
      "sender": "Pizza Max",
      "senderInitial": "P",
      "subject": "Exclusive offer just for you!",
      "preview": "Don't miss out on our latest deals...",
      "date": "May 21",
      "unreadCount": null,
      "isStarred": false,
      "useGenericAvatar": true,
      "avatarColor": "#9BA0A6",
      "emailContent": "",
      "fullSubject": "Exclusive Offer Just For You!"
    }
  ];

  @override
  void onInit() {
    super.onInit();
    loadEmails();
  }

  void loadEmails() {
    isLoading.value = true;
    final List<EmailModel> loadedEmails = fakeJsonData.map((json) {
      return EmailModel(
        id: json['id'],
        sender: json['sender'],
        senderInitial: json['senderInitial'],
        subject: json['subject'],
        preview: json['preview'],
        date: json['date'],
        unreadCount: json['unreadCount'],
        isStarred: json['isStarred'] ?? false,
        avatarColor: json['avatarColor'],
        emailContent: json['emailContent'] ?? '',
        fullSubject: json['fullSubject'] ?? json['subject'],
        useGenericAvatar: json['useGenericAvatar'] ?? false,
      );
    }).toList();

    emails.value = loadedEmails;
    isLoading.value = false;
  }

  void selectEmail(EmailModel email) {
    selectedEmail.value = email;
  }

  void clearSelectedEmail() {
    selectedEmail.value = null;
  }
}
