import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/email_controller.dart';

class EmailDetailScreen extends StatelessWidget {
  EmailDetailScreen({super.key});

  final EmailController controller = Get.find<EmailController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final email = controller.selectedEmail.value;
      if (email == null) {
        return const Scaffold(body: Center(child: Text('No email selected')));
      }

      return Scaffold(
        backgroundColor: const Color(0xFFeeeeee),
        body: SafeArea(
          child: Column(
            children: [
              _buildTopBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildSubjectRow(email.fullSubject, email.sender),
                      _buildEmailCard(email.sender, email.emailContent),
                    ],
                  ),
                ),
              ),
              _buildBottomActions(),
              _buildBottomNav(),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildTopBar() {
    return Container(
      color: const Color(0xFFeeeeee),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back,
                color: Color(0xFF444746), size: 24),
            onPressed: () {
              controller.clearSelectedEmail();
              Get.back();
            },
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.label_off_outlined,
                color: Color(0xFF444746), size: 22),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline,
                color: Color(0xFF444746), size: 22),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.mark_email_unread_outlined,
                color: Color(0xFF444746), size: 22),
            onPressed: () {},
          ),
          IconButton(
            icon:
                const Icon(Icons.more_vert, color: Color(0xFF444746), size: 22),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectRow(String subject, String sender) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              subject,
              style: GoogleFonts.roboto(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF1F1F1F),
                height: 1.3,
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Label chip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0FE),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              sender,
              style: GoogleFonts.roboto(
                fontSize: 11,
                color: const Color(0xFF1A73E8),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.star_border,
            color: Color(0xFF686868),
            size: 22,
          ),
        ],
      ),
    );
  }

  Widget _buildEmailCard(String sender, String content) {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xfff9f9f9),
        // color: Colors.red,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sender header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Sender avatar - purple circle like screenshot
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xffFF8A65),
                  ),
                  child: Center(
                    child: Text(
                      'F',
                      style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Faysal...',
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1F1F1F),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '1 days ago',
                            style: GoogleFonts.roboto(
                              fontSize: 12,
                              color: const Color(0xFF444746),
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Text(
                              'Unsubscribe',
                              style: GoogleFonts.roboto(
                                fontSize: 13,
                                color: const Color(0xFF1A73E8),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.more_vert,
                              color: Color(0xFF444746), size: 20),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Text(
                            'to me ',
                            style: GoogleFonts.roboto(
                              fontSize: 12,
                              color: const Color(0xFF444746),
                            ),
                          ),
                          const Icon(Icons.keyboard_arrow_down,
                              size: 14, color: Color(0xFF444746)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Email body
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            child: _buildEmailBody(content),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailBody(String content) {
    final lines = content.split('\n');
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: lines.map((line) {
            if (line.trim().isEmpty) return const SizedBox(height: 12);
            return Text(
              line,
              style: GoogleFonts.roboto(
                fontSize: 14,
                color: const Color(0xFF1F1F1F),
                height: 1.5,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      color: const Color(0xFFF1F3F4),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF575e71),
                borderRadius: BorderRadius.circular(24),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.reply, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Reply',
                      style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xff575e71),
                borderRadius: BorderRadius.circular(24),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.forward, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Forward',
                      style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: Color(0xFfdbdcde),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.sentiment_satisfied_outlined,
                color: Color(0xff9f9fa3), size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffe8e8e8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 4,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {},
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                          width: 44,
                          height: 28,
                          decoration: BoxDecoration(
                            color: const Color(0xffdce2fa),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(Icons.email,
                              color: Color(0xFF3f465a), size: 24)),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {},
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.videocam_outlined,
                          color: Color(0xFF3f465a), size: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
