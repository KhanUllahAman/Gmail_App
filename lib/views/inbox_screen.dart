import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/email_controller.dart';
import '../models/email_model.dart';
import 'email_detail_screen.dart';

class InboxScreen extends StatelessWidget {
  InboxScreen({super.key});

  final EmailController controller = Get.put(EmailController());

  Color _parseColor(String hex) {
    try {
      return Color(int.parse(hex.replaceFirst('#', '0xFF')));
    } catch (_) {
      return const Color(0xFF607D8B);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F3F4),
      // backgroundColor: Colors.red,
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchBar(),
            _buildPrimaryLabel(),
            _buildPromotionsBanner(),
            Expanded(child: _buildEmailList()),
          ],
        ),
      ),
      floatingActionButton: _buildComposeFAB(),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
      child: Row(
        children: [
          // Hamburger menu
          IconButton(
            icon: const Icon(Icons.menu, color: Color(0xFF444746), size: 24),
            onPressed: () {},
            padding: EdgeInsets.zero,
          ),
          // Search bar
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  Text(
                    'Search in mail',
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      color: const Color(0xFF444746),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Avatar
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF26A69A),
              image: DecorationImage(
                image: NetworkImage('https://i.pravatar.cc/150?img=3'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryLabel() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'Primary',
          style: GoogleFonts.roboto(
            fontSize: 14,
            color: const Color(0xFF444746),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildPromotionsBanner() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20), topRight: Radius.circular(20)),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 7),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(
                Icons.label_important_outline,
                color: Color(0xFF1E8E3E),
                size: 22,
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Promotions',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1F1F1F),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Framer — Framer 3.0 is almost here',
                  style: GoogleFonts.roboto(
                    fontSize: 15,
                    color: const Color(0xFF444746),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmailList() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      return ListView.separated(
        padding: EdgeInsets.zero,
        itemCount: controller.emails.length,
        separatorBuilder: (_, __) =>
            const Divider(height: 0, thickness: 0.5, color: Color(0xFFE0E0E0)),
        itemBuilder: (context, index) {
          final email = controller.emails[index];
          return _buildEmailItem(context, email);
        },
      );
    });
  }

  Widget _buildEmailItem(BuildContext context, EmailModel email) {
    return InkWell(
      onTap: () {
        if (email.emailContent.isNotEmpty) {
          controller.selectEmail(email);
          Get.to(() => EmailDetailScreen(), transition: Transition.rightToLeft);
        }
      },
      child: Container(
        color: Colors.white,
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar circle
            _buildAvatar(email),
            const SizedBox(width: 14),
            // Email content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Text(
                              email.sender,
                              style: GoogleFonts.roboto(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF4f4f4f),
                              ),
                            ),
                            if (email.unreadCount != null) ...[
                              const SizedBox(width: 6),
                              Text(
                                '${email.unreadCount}',
                                style: GoogleFonts.roboto(
                                  fontSize: 13,
                                  color: const Color(0xFF4f4f4f),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      Text(
                        email.date,
                        style: GoogleFonts.roboto(
                          fontSize: 12,
                          color: const Color(0xFF4f4f4f),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              email.subject,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.roboto(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF4f4f4f),
                              ),
                            ),
                            const SizedBox(height: 1),
                            Text(
                              email.preview,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.roboto(
                                fontSize: 13,
                                color: const Color(0xFF4f4f4f),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        email.isStarred ? Icons.star : Icons.star_border,
                        color: email.isStarred
                            ? const Color(0xFFF4B400)
                            : const Color(0xFF606060),
                        size: 20,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(EmailModel email) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _parseColor(email.avatarColor),
      ),
      child: Center(
        child: 
        email.useGenericAvatar
     ? const Icon(Icons.person, color: Colors.white, size: 22)  :
        Text(
          email.senderInitial,
          style: GoogleFonts.roboto(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildComposeFAB() {
    return FloatingActionButton.extended(
      onPressed: () {},
      backgroundColor: const Color(0xffdbe2ff),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      icon: const Icon(Icons.edit, color: Color(0xFf233e85), size: 22),
      label: Text(
        'Compose',
        style: GoogleFonts.roboto(
          color: const Color(0xFF233e85),
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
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
                            color:  const Color(0xffdce2fa),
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
