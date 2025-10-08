// // ignore_for_file: library_private_types_in_public_api

// import 'dart:async';
// import 'dart:math';
// import 'package:ceabox/core/device_responsive.dart';
// import 'package:ceabox/sections/desktop/coordination_section.dart';
// import 'package:ceabox/sections/mobile/coordination_section_mobile.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:ceabox/core/const.dart';
// import 'package:ceabox/helpers/text_utils.dart';
// import 'package:ceabox/kanding_page.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class LandingPage extends StatelessWidget {
//   const LandingPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final ScrollController scrollController = ScrollController();
//     final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
//     final heroKey = GlobalKey();
//     final coordinationKey = GlobalKey();
//     final processKey = GlobalKey();
//     final aboutKey = GlobalKey();
//     final contactKey = GlobalKey();

//     void scrollTo(GlobalKey key) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         final context = key.currentContext;
//         // Ensure the context is valid before scrolling
//         debugPrint('Start  scrolling to sections');
//         if (context != null) {
//           debugPrint('Scrolling to ${key.toString()}');
//           Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
//         }
//       });
//     }

//     void _onMenuTap(String sectionId) {
//       debugPrint('Scrolling to ${key.toString()}');
//       Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
//     }

//     return Scaffold(
//       key: scaffoldKey,
//       endDrawer: ResponsiveLayout.isMobile(context) ? TopAppBarDrawer(onMenuTap: _onMenuTap) : null,
//       backgroundColor: Colors.black,
//       body: SingleChildScrollView(
//         controller: scrollController,
//         child: Column(
//           children: [
//             TopAppBar(
//               onMenuTap: (String section) {
//                 switch (section) {
//                   case 'herokey':
//                     scrollTo(heroKey);
//                     break;
//                   case 'coordinationkey':
//                     scrollTo(coordinationKey);
//                     break;
//                   case 'processkey':
//                     scrollTo(processKey);
//                     break;
//                   case 'aboutkey':
//                     scrollTo(aboutKey);
//                     break;
//                   case 'contact':
//                     scrollTo(contactKey);
//                     break;
//                 }
//               },
//             ),
//             // 🏗 Hero Section
//             Stack(
//               key: heroKey,
//               children: [
//                 SizedBox(
//                   width: double.infinity,
//                   height: 500,
//                   child: Image.asset('assets/images/hero-image.png', fit: BoxFit.cover),
//                 ),
//                 Positioned.fill(
//                   child: Container(
//                     color: Colors.black.withOpacity(0.6),
//                     alignment: Alignment.center,
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Column(
//                           children: [
//                             Row(
//                               children: [
//                                 Spacer(flex: 2),
//                                 Text(
//                                   'Votre Partenaire',
//                                   textAlign: TextAlign.center,
//                                   style: GoogleFonts.quicksand(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.white),
//                                 ),

//                                 Spacer(),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Spacer(flex: 4),
//                                 Text(
//                                   'Rapide et Qualifié',
//                                   textAlign: TextAlign.center,
//                                   style: GoogleFonts.quicksand(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.white),
//                                 ),

//                                 Spacer(),
//                               ],
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 40),
//                         Row(
//                           children: [
//                             Spacer(flex: 4),
//                             Container(
//                               width: 250,
//                               height: 48,
//                               decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
//                               alignment: Alignment.center,
//                               child: TextUtils(size: 16, color: Colors.black, weight: FontWeight.bold, text: 'Contactez-nous'),
//                             ),
//                             Spacer(),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 40),
//             // 🧱 Description + Video
//             FastDescriptonAndVideo(),
//             Container(
//               width: double.infinity,
//               height: 200,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(color: Colors.white),
//               child: TextUtils(size: 32, color: AppColors.black, weight: FontWeight.w400, text: "Coordination"),
//             ),
//             // 🔄 Coordination Section
//             Container(key: coordinationKey, color: Colors.white, height: ResponsiveLayout.isMobile(context) ? 1100 : 600, width: double.infinity, child: ResponsiveLayout.isMobile(context) ? CoordinationSectionMobile() : CoordinationSection()),
//             Container(
//               width: double.infinity,
//               height: 200,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(color: Colors.white),
//               child: TextUtils(size: 32, color: AppColors.black, weight: FontWeight.w400, text: "Processus Fast-Track"),
//             ),
//             // 🧩 Fast-Track Process Section
//             LeanSection(),
//             // 🏢 About Section
//             Container(
//               width: double.infinity,
//               height: 200,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(color: Colors.white),
//               child: TextUtils(size: 32, color: AppColors.black, weight: FontWeight.w400, text: "A propos "),
//             ),
//             // 📚 About Me (BAYA)
//             AboutMe(aboutKey: aboutKey),
//             // 💬 Contact Form
//             ContactSection(contactKey: contactKey),

//             const SizedBox(height: 60),

//             // 📞 Footer
//             CEAFooter(),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'dart:math';
import 'package:ceabox/core/device_responsive.dart';
import 'package:ceabox/sections/desktop/coordination_section.dart';
import 'package:ceabox/sections/mobile/coordination_section_mobile.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ceabox/core/const.dart';
import 'package:ceabox/helpers/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

// class TopAppBarScrolable extends StatelessWidget {
//   final String activeSection;
//   final Function(String) onMenuTap;

//   const TopAppBarScrolable({super.key, required this.activeSection, required this.onMenuTap});

//   @override
//   Widget build(BuildContext context) {
//     final menuItems = [
//       {'id': 'herokey', 'title': 'Accueil'},
//       {'id': 'coordinationkey', 'title': 'Coordination'},
//       {'id': 'processkey', 'title': 'Processus'},
//       {'id': 'aboutkey', 'title': 'À Propos'},
//       {'id': 'contact', 'title': 'Contact'},
//     ];

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
//       color: Colors.black.withOpacity(0.7), // semi-transparent background
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: menuItems.map((item) {
//           final isActive = activeSection == item['id'];

//           return GestureDetector(
//             onTap: () => onMenuTap(item['id']!),
//             child: Container(
//               margin: const EdgeInsets.symmetric(horizontal: 16),
//               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//               decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), color: isActive ? Colors.orange : Colors.transparent),
//               child: Text(
//                 item['title']!,
//                 style: TextStyle(color: isActive ? Colors.black : Colors.white, fontWeight: isActive ? FontWeight.bold : FontWeight.normal, fontSize: 16),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }

class TopAppBar extends StatelessWidget {
  final Function(String section) onMenuTap;
  final String currentSection;

  const TopAppBar({super.key, required this.onMenuTap, required this.currentSection});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Image.asset('assets/images/logo-cea-box.png', height: 40),
          const Spacer(),
          if (!isMobile) ...[
            _MenuItem(label: "Home", isActive: currentSection == "herokey", onTap: () => onMenuTap("herokey")),
            _MenuItem(label: "Coordination", isActive: currentSection == "coordinationkey", onTap: () => onMenuTap("coordinationkey")),
            _MenuItem(label: "Processus Fast-Track", isActive: currentSection == "processkey", onTap: () => onMenuTap("processkey")),
            _MenuItem(label: "À propos", isActive: currentSection == "aboutkey", onTap: () => onMenuTap("aboutkey")),
            _MenuItem(label: "Contact", isActive: currentSection == "contact", onTap: () => onMenuTap("contact")),
          ] else ...[
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _MenuItem({required this.label, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isActive ? Colors.white.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: isActive ? Border.all(color: Colors.white.withOpacity(0.3)) : null,
          ),
          child: Text(
            label,
            style: TextStyle(color: isActive ? Colors.white : Colors.white.withOpacity(0.8), fontSize: 16, fontWeight: isActive ? FontWeight.w600 : FontWeight.normal),
          ),
        ),
      ),
    );
  }
}

class TopAppBarDrawer extends StatelessWidget {
  final Function(String section) onMenuTap;

  const TopAppBarDrawer({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        children: [
          DrawerHeader(child: Image.asset('assets/images/logo-cea-box.png')),
          _DrawerItem(label: "Home", onTap: () => _onItemTap(context, "herokey")),
          _DrawerItem(label: "Coordination", onTap: () => _onItemTap(context, "coordinationkey")),
          _DrawerItem(label: "Processus Fast-Track", onTap: () => _onItemTap(context, "processkey")),
          _DrawerItem(label: "À propos", onTap: () => _onItemTap(context, "aboutkey")),
          _DrawerItem(label: "Contact", onTap: () => _onItemTap(context, "contact")),
        ],
      ),
    );
  }

  void _onItemTap(BuildContext context, String section) {
    Navigator.of(context).maybePop();
    onMenuTap(section);
  }
}

class _DrawerItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _DrawerItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 18)),
      onTap: onTap,
    );
  }
}

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final ScrollController scrollController = ScrollController();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey heroKey = GlobalKey();
  final GlobalKey coordinationKey = GlobalKey();
  final GlobalKey processKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  String currentSection = 'herokey';

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final sections = [
      {'key': heroKey, 'id': 'herokey'},
      {'key': coordinationKey, 'id': 'coordinationkey'},
      {'key': processKey, 'id': 'processkey'},
      {'key': aboutKey, 'id': 'aboutkey'},
      {'key': contactKey, 'id': 'contact'},
    ];

    for (final section in sections) {
      final GlobalKey key = section['key'] as GlobalKey;
      final BuildContext? context = key.currentContext;

      if (context != null) {
        final RenderBox renderBox = context.findRenderObject() as RenderBox;
        final position = renderBox.localToGlobal(Offset.zero);
        final size = renderBox.size;

        // Check if section is currently in view
        if (position.dy <= 200 && position.dy + size.height > 80) {
          if (currentSection != section['id']) {
            setState(() {
              currentSection = section['id'] as String;
            });
          }
          break;
        }
      }
    }
  }

  void scrollTo(GlobalKey key) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = key.currentContext;
      if (context != null) {
        final RenderBox renderBox = context.findRenderObject() as RenderBox;
        final position = renderBox.localToGlobal(Offset.zero);

        // Calculate scroll offset relative to current scroll position
        final targetPosition = scrollController.offset + position.dy - 80;
        final maxScroll = scrollController.position.maxScrollExtent;
        final minScroll = scrollController.position.minScrollExtent;

        // Clamp the target position to valid range
        final clampedPosition = targetPosition.clamp(minScroll, maxScroll);

        scrollController.animateTo(clampedPosition, duration: const Duration(milliseconds: 1000), curve: Curves.easeInOutCubic);
      }
    });
  }

  void _onMenuTap(String sectionId) {
    switch (sectionId) {
      case 'herokey':
        scrollTo(heroKey);
        break;
      case 'coordinationkey':
        scrollTo(coordinationKey);
        break;
      case 'processkey':
        scrollTo(processKey);
        break;
      case 'aboutkey':
        scrollTo(aboutKey);
        break;
      case 'contact':
        scrollTo(contactKey);
        break;
    }
  }

  // void scrollTo(GlobalKey key) {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     final context = key.currentContext;
  //     if (context != null) {
  //       Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
  //     }
  //   });
  // }

  // void _onMenuTap(String sectionId) {
  //   switch (sectionId) {
  //     case 'herokey':
  //       scrollTo(heroKey);
  //       break;
  //     case 'coordinationkey':
  //       scrollTo(coordinationKey);
  //       break;
  //     case 'processkey':
  //       scrollTo(processKey);
  //       break;
  //     case 'aboutkey':
  //       scrollTo(aboutKey);
  //       break;
  //     case 'contact':
  //       scrollTo(contactKey);
  //       break;
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      endDrawer: ResponsiveLayout.isMobile(context) ? TopAppBarDrawer(onMenuTap: _onMenuTap) : null,
      backgroundColor: Colors.black,
      body: Column(
        children: [
          TopAppBar(onMenuTap: _onMenuTap, currentSection: currentSection),
          Expanded(
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                children: [
                  Container(
                    key: heroKey,
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              height: 500,
                              child: Image.asset('assets/images/hero-image.png', fit: BoxFit.cover),
                            ),
                            Positioned.fill(
                              child: Container(
                                color: Colors.black.withOpacity(0.6),
                                alignment: Alignment.center,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Column(
                                      children: [
                                        Row(
                                          children: [
                                            Spacer(flex: 2),
                                            Text(
                                              'Votre Partenaire',
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.quicksand(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.white),
                                            ),
                                            Spacer(),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Spacer(flex: 4),
                                            Text(
                                              'Rapide et Qualifié',
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.quicksand(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.white),
                                            ),
                                            Spacer(),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 40),
                                    Row(
                                      children: [
                                        Spacer(flex: 4),
                                        Container(
                                          width: 250,
                                          height: 48,
                                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                                          alignment: Alignment.center,
                                          child: TextUtils(size: 16, color: Colors.black, weight: FontWeight.bold, text: 'Contactez-nous'),
                                        ),
                                        Spacer(),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),
                        // Description + Video
                        FastDescriptonAndVideo(),
                      ],
                    ),
                  ),
                  // Container(
                  //   width: double.infinity,
                  //   height: 200,
                  //   alignment: Alignment.center,
                  //   decoration: BoxDecoration(color: Colors.white),
                  //   child: TextUtils(size: 32, color: AppColors.black, weight: FontWeight.w400, text: "Coordination"),
                  // ),
                  Container(
                    width: double.infinity,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: Colors.white),
                  ),
                  // Coordination Section
                  Container(key: coordinationKey, color: Colors.white, height: ResponsiveLayout.isMobile(context) ? 1100 : 600, width: double.infinity, child: ResponsiveLayout.isMobile(context) ? CoordinationSectionMobile() : CoordinationSection()),
                  Container(
                    width: double.infinity,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: Colors.white),
                  ),
                  // Container(
                  //   width: double.infinity,
                  //   height: 200,
                  //   alignment: Alignment.center,
                  //   decoration: BoxDecoration(color: Colors.white),
                  //   child: TextUtils(size: 32, color: AppColors.black, weight: FontWeight.w400, text: "Processus Fast-Track"),
                  // ),
                  // Fast-Track Process Section
                  Container(key: processKey, child: LeanSection()),
                  // About Section
                  Container(
                    width: double.infinity,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: Colors.white),
                  ),
                  // Container(
                  //   width: double.infinity,
                  //   height: 200,
                  //   alignment: Alignment.center,
                  //   decoration: BoxDecoration(color: Colors.white),
                  //   child: TextUtils(size: 32, color: AppColors.black, weight: FontWeight.w400, text: "A propos "),
                  // ),
                  // About Me (BAYA)
                  Container(key: aboutKey, child: AboutMe()),
                  // Contact Form
                  Container(key: contactKey, child: ContactSection()),
                  const SizedBox(height: 60),
                  // Footer
                  CEAFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FastDescriptonAndVideo extends StatefulWidget {
  const FastDescriptonAndVideo({super.key});

  @override
  State<FastDescriptonAndVideo> createState() => _FastDescriptonAndVideoState();
}

class _FastDescriptonAndVideoState extends State<FastDescriptonAndVideo> {
  bool isShowingdetails = false;
  @override
  Widget build(BuildContext context) {
    bool isMobile = ResponsiveLayout.isMobile(context);
    return isMobile
        ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Rich title text
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 26, color: Colors.white, height: 1.5),
                    children: [
                      TextSpan(
                        text: 'CEA BOX ',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const TextSpan(text: 'accompagne les maîtres d’ouvrages dans la réalisation de projets complexes avec une approche '),
                      TextSpan(
                        text: 'Fast – Track',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange),
                      ),
                      const TextSpan(text: ' maitrisée '),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Text content
                TextUtils(size: 20, textAlign: TextAlign.start, color: const Color(0xffBED7D3), weight: FontWeight.w500, text: 'CEA BOX est une entreprise générale de construction spécialisée dans la construction fast-track.'),
                const SizedBox(height: 12),
                TextUtils(
                  size: 16,
                  color: Colors.white,
                  textAlign: TextAlign.start,
                  weight: FontWeight.w400,
                  text: 'De la planification à l’exécution, nous mettons en œuvre tous les moyens nécessaires pour concrétiser, en un temps  records, vos projets de construction',
                ),
                const SizedBox(height: 24),
                TextUtils(size: 20, textAlign: TextAlign.start, color: const Color(0xffBED7D3), weight: FontWeight.w500, text: 'Nous somme sur le chantier depuis 2008'),

                const SizedBox(height: 24),
                TextUtils(
                  size: 18,
                  color: Colors.white,
                  textAlign: TextAlign.start,
                  weight: FontWeight.w400,
                  maxLine: 10,
                  text:
                      'Fondée à Alger en 2024 dans la commune de Bir - khadem, la société CEA BOX est une entreprise innovante spécialisée dans les études TCE et réalisation Fast track de tous types de bâtiments neufs et en rénovation. Elle est dirigée par Mme Baya BENZINEB, Docteur en architecture et Responsable Travaux sur des chantiers d’envergures en France, au Luxembourg et en Asie Centrale de 2004 à 2023.',
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: () {
                    setState(() {
                      isShowingdetails = !isShowingdetails;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    decoration: BoxDecoration(color: const Color(0xff1D2130), borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextUtils(size: 18, color: Colors.white, weight: FontWeight.w500, text: "Découvrez qui somme nous"),
                        const SizedBox(width: 8),
                        Transform.rotate(
                          angle: -pi * (isShowingdetails ? 0.5 : -0.5),
                          child: const Icon(Icons.arrow_forward, color: Colors.white, size: 24),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                !isShowingdetails
                    ? SizedBox()
                    : Container(
                        width: MediaQuery.sizeOf(context).width * 0.9,
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                        decoration: BoxDecoration(color: const Color(0xff1D2130), borderRadius: BorderRadius.circular(12)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextUtils(size: 22, textAlign: TextAlign.start, color: Color(0xffBED7D3), weight: FontWeight.w500, text: 'Notre expertise et notre savoir-faire'),
                            SizedBox(height: 15),
                            TextUtils(
                              size: 18,
                              color: Colors.white,
                              textAlign: TextAlign.start,
                              weight: FontWeight.w400,
                              maxLine: 10,
                              text:
                                  'Notre expertise et notre savoir-faire nous permettent d’élaborer les études techniques avec une grande précisions et d’exécuter de façon efficace et sure les travaux, tout en préservant les codes intrinsèques d’une opération classique en terme de QUALITE, SECURITE et BUDGET.',
                            ),
                            SizedBox(height: 20),
                            Container(
                              width: double.infinity,

                              child: VideoPlayerWidget(videoUrl: 'https://res.cloudinary.com/dgrylbs4b/video/upload/v1757627499/CEA_BOX_3_bnrvre.mp4', autoPlay: true, showControls: true),
                            ),
                          ],
                        ),
                      ),
                const SizedBox(height: 80),

                !isShowingdetails
                    ? SizedBox()
                    : Align(
                        alignment: Alignment.center,
                        child: Container(
                          width: MediaQuery.sizeOf(context).width * 0.9,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                          decoration: BoxDecoration(color: const Color(0xff1D2130), borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextUtils(size: 22, textAlign: TextAlign.start, color: Color(0xffBED7D3), weight: FontWeight.w500, text: 'Ce n’est que le début mais pas que'),
                              SizedBox(height: 15),
                              TextUtils(
                                size: 18,
                                color: Colors.white,
                                textAlign: TextAlign.start,
                                weight: FontWeight.w400,
                                maxLine: 10,
                                text:
                                    'Fondée à Alger en 2024 dans la commune de Bir - khadem, la société CEA BOX est une entreprise innovante spécialisée dans les études TCE et réalisation Fast track de tous types de bâtiments neufs et en rénovation. Elle est dirigée par Mme Baya BENZINEB, Docteur en architecture et Responsable Travaux sur des chantiers d’envergures en France, au Luxembourg et en Asie Centrale de 2004 à 2023.',
                              ),
                              SizedBox(height: 20),
                              Container(
                                width: double.infinity,

                                child: VideoPlayerWidget(videoUrl: 'https://res.cloudinary.com/dgrylbs4b/video/upload/v1757627499/CEA_BOX_3_bnrvre.mp4', autoPlay: true, showControls: true),
                              ),
                            ],
                          ),
                        ),
                      ),
              ],
            ),
          )
        : Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 32, color: Colors.white, height: 1.5),
                    children: [
                      TextSpan(
                        text: 'CEA BOX ',
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const TextSpan(text: 'accompagne les maîtres d’ouvrages dans la réalisation de projets complexes avec une approche '),
                      TextSpan(
                        text: 'Fast – Track',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange, //  highlight style
                        ),
                      ),
                      const TextSpan(text: ' maitrisée '),
                    ],
                  ),
                ),

                SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextUtils(size: 22, textAlign: TextAlign.start, color: Color(0xffBED7D3), weight: FontWeight.w500, text: 'CEA BOX est une entreprise générale de construction spécialisée dans la construction fast-track.'),
                          const SizedBox(height: 12),
                          TextUtils(
                            size: 18,
                            color: Colors.white,
                            textAlign: TextAlign.start,
                            weight: FontWeight.w400,
                            text: 'De la planification à l’exécution, nous mettons en œuvre tous les moyens nécessaires pour concrétiser, en un tempsrecords, vos projets de construction',
                          ),
                          SizedBox(height: 16),
                          TextUtils(size: 22, textAlign: TextAlign.start, color: Color(0xffBED7D3), weight: FontWeight.w500, text: 'Nous somme sur le chantier depuis 2008'),
                          const SizedBox(height: 12),
                          TextUtils(
                            size: 18,
                            color: Colors.white,
                            textAlign: TextAlign.start,
                            weight: FontWeight.w400,
                            maxLine: 10,
                            text:
                                'Notre expertise et notre savoir-faire nous permettent d’élaborer les études techniques avec une grande précisions et d’exécuter de façon efficace et sure les travaux, tout en préservant les codes intrinsèques d’une opération classique en terme de QUALITE, SECURITE et BUDGET.',
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                  ],
                ),
                SizedBox(height: 40),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        setState(() {
                          isShowingdetails = !isShowingdetails;
                        });
                      },

                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                        decoration: BoxDecoration(color: const Color(0xff1D2130), borderRadius: BorderRadius.circular(12)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextUtils(size: 18, color: Colors.white, weight: FontWeight.w500, text: "Découvrez qui somme nous"),
                            const SizedBox(width: 8),
                            Transform.rotate(
                              angle: -pi * (isShowingdetails ? 0.5 : -0.5),
                              child: const Icon(Icons.arrow_forward, color: Colors.white, size: 24),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    TextUtils(size: 16, color: AppColors.white, weight: FontWeight.w400, text: "Faites défiler pour découvrir notre histoire, notre engagement et nos valeurs."),
                  ],
                ),
                SizedBox(height: 40),
                // Details sections
                !isShowingdetails
                    ? SizedBox()
                    : Align(
                        alignment: Alignment.center,
                        child: Container(
                          width: MediaQuery.sizeOf(context).width * 0.9,
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                          decoration: BoxDecoration(color: const Color(0xff1D2130), borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextUtils(size: 22, textAlign: TextAlign.start, color: Color(0xffBED7D3), weight: FontWeight.w500, text: 'Ce n’est que le début mais pas que'),
                              SizedBox(height: 15),
                              TextUtils(
                                size: 18,
                                color: Colors.white,
                                textAlign: TextAlign.start,
                                weight: FontWeight.w400,
                                maxLine: 10,
                                text:
                                    'Fondée à Alger en 2024 dans la commune de Bir - khadem, la société CEA BOX est une entreprise innovante spécialisée dans les études TCE et réalisation Fast track de tous types de bâtiments neufs et en rénovation. Elle est dirigée par Mme Baya BENZINEB, Docteur en architecture et Responsable Travaux sur des chantiers d’envergures en France, au Luxembourg et en Asie Centrale de 2004 à 2023.',
                              ),
                              SizedBox(height: 20),
                              Container(
                                width: double.infinity,

                                child: VideoPlayerWidget(videoUrl: 'https://res.cloudinary.com/dgrylbs4b/video/upload/v1757627499/CEA_BOX_3_bnrvre.mp4', autoPlay: true, showControls: true),
                              ),
                            ],
                          ),
                        ),
                      ),
              ],
            ),
          );
  }
}

class AboutMe extends StatelessWidget {
  const AboutMe({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AboutMeSection(),
          SizedBox(height: 24),
          ComponentContainer(),
          SizedBox(height: 24),
          // Caroussel for projects inside about me
          SizedBox(height: 24),
          VerticalCarouselMobile(),
        ],
      ),
    );
  }
}

class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = ResponsiveLayout.isMobile(context);
    return isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Title
              TextUtils(size: 24, color: const Color(0xffBED7D3), weight: FontWeight.bold, textAlign: TextAlign.center, text: 'Un parcours transversal atypique en Designe et en Travaux'),
              const SizedBox(height: 24),

              // Subtitle
              TextUtils(size: 20, color: const Color(0xffBED7D3), weight: FontWeight.w400, textAlign: TextAlign.center, text: "Baya BENZINEB Architecte,\nDocteur de l'université de France 46 ans,\nFranco-algérienne,"),
              const SizedBox(height: 24),

              // Image
              Container(
                width: 200,
                height: 320,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: const DecorationImage(image: AssetImage('assets/images/baya-1.png'), fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 24),

              // Paragraph 1
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextUtils(
                  size: 16,
                  color: Colors.white,
                  textAlign: TextAlign.start,
                  weight: FontWeight.w400,
                  maxLine: 20,
                  text:
                      "Forte de plus de 20 ans d'expérience, elle a su construire un parcours atypique en architecture et ingénierie.\n\n"
                      "D'abord Architecte dans une agence à taille humaine : Agence d'architecture Daniel LECOMPTE dans le Nord-Est de la France,\n"
                      "puis ingénieure d'étude d'exécution au sein de la Direction Technique de Bouygues Construction où elle pilote le Design EXE de plusieurs projets hospitaliers en Île-de-France et dans le Nord, ainsi que d'autres opérations majeures à Paris.",
                ),
              ),
              const SizedBox(height: 24),

              // Paragraph 2
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextUtils(
                  size: 16,
                  color: Colors.white,
                  textAlign: TextAlign.start,
                  weight: FontWeight.w400,
                  maxLine: 10,
                  text: "Par la suite, elle intègre Bouygues Bâtiment International pour prendre la responsabilité du pôle travaux CEA sur des chantiers d'envergure en Asie Centrale et au Luxembourg.",
                ),
              ),
              const SizedBox(height: 32),

              // Button
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                decoration: BoxDecoration(color: const Color(0xff1D2130), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextUtils(size: 18, color: Colors.white, weight: FontWeight.w500, text: "Découvrez quelques projets"),
                    const SizedBox(width: 8),
                    Transform.rotate(
                      angle: -pi * 4,
                      child: const Icon(Icons.arrow_forward, color: Colors.white, size: 24),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Row(
                children: [
                  Spacer(flex: 2),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextUtils(size: 28, color: const Color(0xffBED7D3), weight: FontWeight.bold, text: 'Un parcours transversal atypique en Designe et en Travaux'),
                      const SizedBox(height: 24),
                      TextUtils(size: 24, color: const Color(0xffBED7D3), textAlign: TextAlign.start, weight: FontWeight.w400, text: "Baya BENZINEB, Architecte \nDocteur de l'université de France \nFranco-algérienne, 46 ans"),
                      const SizedBox(height: 24),
                    ],
                  ),
                  Spacer(flex: 5),
                ],
              ),
              Row(
                children: [
                  Spacer(),
                  // Image à gauche
                  Container(
                    width: 340,
                    height: 340,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(image: AssetImage('assets/images/baya-1.png'), fit: BoxFit.cover),
                    ),
                  ),
                  SizedBox(width: 30),
                  // Texte à droite
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextUtils(
                          size: 16,
                          color: Colors.white,
                          textAlign: TextAlign.start,
                          weight: FontWeight.w400,
                          maxLine: 10,
                          text:
                              "Forte de plus de 20 ans d'expérience, elle a su construire un parcours atypique en architecture et ingénierie.\n\n"
                              "D'abord Architecte dans une agence à taille humaine : Agence d'architecture Daniel LECOMPTE dans le Nord-Est de la France,\n"
                              "puis ingénieure d'étude d'exécution au sein de la Direction Technique de Bouygues Construction où elle pilote le Design EXE de plusieurs projets hospitaliers en Île-de-France et dans le Nord, ainsi que d'autres opérations majeures à Paris.",
                        ),
                        const SizedBox(height: 24),
                        TextUtils(
                          size: 16,
                          color: Colors.white,
                          textAlign: TextAlign.start,
                          weight: FontWeight.w400,
                          maxLine: 10,
                          text: "Par la suite, elle intègre Bouygues Bâtiment International pour prendre la responsabilité du pôle travaux CEA sur des chantiers d'envergure en Asie Centrale et au Luxembourg.",
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                ],
              ),
              SizedBox(height: 24),
            ],
          );
  }
}

// LEAN SECTION
class LeanSection extends StatefulWidget {
  const LeanSection({super.key});

  @override
  State<LeanSection> createState() => _LeanSectionState();
}

class _LeanSectionState extends State<LeanSection> {
  int selectedIndex = 0;

  final List<String> titles = ['Le Lean management', 'Diviser pour mieux régner'];

  final List<Widget> contents = [
    RichText(
      text: TextSpan(
        style: const TextStyle(color: Colors.black, fontSize: 18, height: 1.5),
        children: [
          TextSpan(text: 'Au '),
          TextSpan(
            text: 'CEA BOX',
            style: TextStyle(color: Color(0xFFFF7900), fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text:
                ', Le Lean s\'applique tout d\'abord en amont des projets au niveau de l\'organisation de l\'entreprise, dans ses Méthodes de travail. Puis le Lean est intégré lors des Etudes. Ensuite il se décline en phase Chantier par la mise en œuvre des principes retenus dans les phases précédentes et la mise en place d’automatismes simples et de bon sens qui visent à industrialiser les procédés constructifs et à optimiser continuellement les délais de production. Pour finir, les leçons apprises alimentent les chantiers futurs.',
          ),
        ],
      ),
    ),
    RichText(
      text: TextSpan(
        style: const TextStyle(color: Colors.black, fontSize: 18, height: 1.5),
        children: [
          TextSpan(text: 'Le '),
          TextSpan(
            text: 'FAST TRACK ',
            style: TextStyle(color: Color(0xFFFF7900), fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text:
                's’appuie sur une approche LEAN pour optimiser les processus. Les stratégies d’études, d’achats et de production doivent être divisés en fonction du niveau de complexité de chaque lot de travail (WP – Work Package) du projet qui constitue la structure de découpage du projet (WBS – Work Breakdown Structure). Cette approche permet d’adapter les efforts selon des critères de complexité prédéfinis tout en optimisant continuellement les délais de production et en éliminant les pertes de temps et d’efficacité.',
          ),
        ],
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      width: double.infinity,
      color: Colors.grey[100],

      padding: const EdgeInsets.all(24.0),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER TABS
                Wrap(
                  runSpacing: 12,
                  spacing: 12,
                  children: List.generate(titles.length, (index) {
                    final isSelected = selectedIndex == index;
                    return GestureDetector(
                      onTap: () => setState(() => selectedIndex = index),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            titles[index],
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w300, color: isSelected ? Colors.black : Colors.grey),
                          ),
                          const SizedBox(height: 4),
                          if (isSelected) Container(width: 160, height: 1, color: Colors.grey),
                        ],
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),
                AnimatedSwitcher(duration: const Duration(milliseconds: 800), child: contents[selectedIndex]),
                const SizedBox(height: 24),
                Image.asset("assets/images/lean-manager.png", height: 240, width: double.infinity, fit: BoxFit.cover),
              ],
            )
          : Container(
              height: 600,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TEXT COLUMN
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: List.generate(titles.length, (index) {
                            final isSelected = selectedIndex == index;
                            return GestureDetector(
                              onTap: () => setState(() => selectedIndex = index),
                              child: Container(
                                margin: const EdgeInsets.only(right: 24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      titles[index],
                                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300, color: isSelected ? Colors.black : Colors.grey),
                                    ),
                                    const SizedBox(height: 4),
                                    if (isSelected) Container(width: 180, height: 1, color: Colors.grey),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 60),
                        AnimatedSwitcher(duration: const Duration(milliseconds: 800), child: contents[selectedIndex]),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(child: Image.asset("assets/images/lean-manager.png", height: 400, fit: BoxFit.cover)),
                ],
              ),
            ),
    );
  }
}

// VERTICAL SCROLL CAROUSEL WITH TITLE
class VerticalCarouselMobile extends StatefulWidget {
  const VerticalCarouselMobile({super.key});

  @override
  _VerticalCarouselMobileState createState() => _VerticalCarouselMobileState();
}

class _VerticalCarouselMobileState extends State<VerticalCarouselMobile> {
  late final PageController _controller;
  late final Timer _autoScrollTimer;
  bool toggleShpowProject = false;

  final List<Map<String, String>> items = [
    {'image': 'assets/images/project-1.png', 'title': '◊ Parlement Européen du Luxembourg\n05 /2022 – 07 / 2023'},
    {'image': 'assets/images/project-2.png', 'title': '◊ Hôtel Présidentiel ARKADAG\nAchgabat, Turkménistan\n10 /2019 – 04 / 2022'},
    {'image': 'assets/images/project-3.png', 'title': '◊ La tribune du Gouvernement\nAchgabat, Turkménistan\n10 /2018- 09 / 2019'},
    {'image': 'assets/images/project-4.png', 'title': '◊ Hippodrome de Paris Longchamp\nParis, France\n06 / 2017 – 09/ 2018'},
    {'image': 'assets/images/project-5.png', 'title': '◊ Palais de justice de Paris\nParis, France\n01 / 2015 – 05 / 2017'},
  ];

  int _currentIndex = 1000;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: _currentIndex);
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      _currentIndex++;
      if (mounted && toggleShpowProject) {
        _controller.animateToPage(_currentIndex, duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
      }
    });
  }

  @override
  void dispose() {
    _autoScrollTimer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final actualIndex = _currentIndex % items.length;
    final screenWidth = MediaQuery.of(context).size.width;

    return Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),

        child: Column(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  toggleShpowProject = !toggleShpowProject;
                });
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextUtils(size: 18, color: AppColors.white, weight: FontWeight.w500, text: toggleShpowProject ? "Fermer les projets" : "Découvrez quelques projets marquants du parcours"),
                  SizedBox(width: 8),
                  toggleShpowProject
                      ? Transform.rotate(
                          angle: -pi * 2.5,
                          child: Icon(Icons.arrow_forward, color: AppColors.white, size: 24),
                        )
                      : Transform.rotate(
                          angle: -pi * -2.5,
                          child: Icon(Icons.arrow_forward, color: AppColors.white, size: 24),
                        ),
                ],
              ),
            ),

            SizedBox(height: 20),
            if (toggleShpowProject)
              Container(
                decoration: BoxDecoration(color: const Color(0xffBED7D3), borderRadius: BorderRadius.circular(12)),
                height: 500,
                width: screenWidth * 0.8,
                child: PageView.builder(
                  scrollDirection: Axis.vertical,
                  controller: _controller,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final current = items[index % items.length];
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(current['image']!, fit: BoxFit.cover, width: double.infinity, height: 400),
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 20),
            if (toggleShpowProject)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  items[actualIndex]['title']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, height: 1.4),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class ComponentContainer extends StatelessWidget {
  const ComponentContainer({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = ResponsiveLayout.isMobile(context);
    return Container(
      height: isMobile ? 900 : 600,
      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(16)),
      child: isMobile
          ? Column(
              children: [
                SizedBox(width: 24),

                /// Left Side: Texts
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextUtils(text: '⚡️ CEA BOX', size: 26, weight: FontWeight.bold, color: Color(0xffBED7D3), textAlign: TextAlign.start),
                      SizedBox(height: 16),
                      TextUtils(
                        text:
                            "Des chantiers d'exception. Meme si notre nom est récent, notre fondation s’appuie sur 20 ans d’expérience sur le terrain menant à une grande capacité de coordination, d’anticipation, et de réactivité. Choisir notre entreprise, c’est choisir un partenaire fiable, structuré et agile.",
                        size: 18,
                        color: Colors.white,
                        weight: FontWeight.w400,
                        textAlign: TextAlign.start,
                      ),
                      SizedBox(height: 12),
                      TextUtils(text: 'Construire vite et bien. Choisir CEA BOX', size: 16, color: Colors.white, weight: FontWeight.w500, textAlign: TextAlign.start),
                      SizedBox(height: 24),
                      TextUtils(text: '🎯 ⁠Etude TCE & Interférences CEA CET GO', size: 18, weight: FontWeight.bold, color: Color(0xffBED7D3), textAlign: TextAlign.start),
                      TextUtils(text: '🎯 Chantier fast-track', size: 18, weight: FontWeight.bold, color: Color(0xffBED7D3), textAlign: TextAlign.start),
                      TextUtils(text: '📍 Votre projet est urgent, notre méthode est la solution.', size: 18, weight: FontWeight.bold, color: Color(0xffBED7D3), textAlign: TextAlign.start),
                    ],
                  ),
                ),

                const SizedBox(width: 32),

                /// Right Side: Placeholder Video Player
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 500,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey,
                      image: DecorationImage(image: AssetImage("assets/images/video-image.png"), fit: BoxFit.cover),
                    ),
                    child: const Center(child: Icon(Icons.play_circle_fill, size: 64, color: Colors.grey)),
                  ),
                ),
                SizedBox(width: 24),
              ],
            )
          : Row(
              children: [
                SizedBox(width: 24),

                /// Left Side: Texts
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextUtils(text: '⚡️ CEA BOX', size: 26, weight: FontWeight.bold, color: Color(0xffBED7D3), textAlign: TextAlign.start),
                      SizedBox(height: 16),
                      TextUtils(
                        text:
                            "Des chantiers d'exception. Meme si notre nom est récent, notre fondation s’appuie sur 20 ans d’expérience sur le terrain menant à une grande capacité de coordination, d’anticipation, et de réactivité. Choisir notre entreprise, c’est choisir un partenaire fiable, structuré et agile.",
                        size: 18,
                        color: Colors.white,
                        weight: FontWeight.w400,
                        textAlign: TextAlign.start,
                      ),
                      SizedBox(height: 12),
                      TextUtils(text: 'Construire vite et bien. Choisir CEA BOX', size: 16, color: Colors.white, weight: FontWeight.w500, textAlign: TextAlign.start),
                      SizedBox(height: 24),
                      TextUtils(text: '🎯 ⁠Etude TCE & Interférences CEA CET GO', size: 18, weight: FontWeight.bold, color: Color(0xffBED7D3), textAlign: TextAlign.start),
                      TextUtils(text: '🎯 Chantier fast-track', size: 18, weight: FontWeight.bold, color: Color(0xffBED7D3), textAlign: TextAlign.start),
                      TextUtils(text: '📍 Votre projet est urgent, notre méthode est la solution.', size: 18, weight: FontWeight.bold, color: Color(0xffBED7D3), textAlign: TextAlign.start),
                    ],
                  ),
                ),

                const SizedBox(width: 32),

                /// Right Side: Placeholder Video Player
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 500,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey,
                      image: DecorationImage(image: AssetImage("assets/images/video-image.png"), fit: BoxFit.cover),
                    ),
                    child: const Center(child: Icon(Icons.play_circle_fill, size: 64, color: Colors.grey)),
                  ),
                ),
                SizedBox(width: 24),
              ],
            ),
    );
  }
}

// Contact us section
class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _locationController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  String _selectedProjectType = 'Construction neuve';

  final List<String> _projectTypes = ['Construction neuve', 'Réhabilitation', 'Extension'];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 700;

        return Container(
          width: double.infinity,
          color: Colors.white.withOpacity(0.95),
          padding: const EdgeInsets.all(24),
          child: Stack(
            children: [
              if (!isMobile) Positioned(bottom: 0, left: 0, child: Image.asset('assets/images/hello.png', fit: BoxFit.cover, width: 380, height: 300)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  isMobile
                      ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [contactInfo(isMobile), const SizedBox(height: 30), contactForm()])
                      : Column(
                          children: [
                            Container(
                              width: double.infinity,
                              height: 200,
                              alignment: Alignment.center,

                              child: TextUtils(size: 32, color: AppColors.black, weight: FontWeight.w400, text: "Contact us"),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: contactInfo(isMobile)),
                                const SizedBox(width: 40),
                                Expanded(child: contactForm()),
                              ],
                            ),
                          ],
                        ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget contactInfo(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextUtils(text: 'Bienvenue sur notre\ncentre d’assistance !', size: 24, weight: FontWeight.bold, color: Colors.black, textAlign: TextAlign.left),
        const SizedBox(height: 20),
        TextUtils(
          text: "Notre équipe d’experts est à votre écoute. Que vous ayez des questions, ou que vous souhaitiez démarrer votre projet, remplissez le formulaire ou utilisez les coordonnées fournies pour nous contacter.\nVotre satisfaction est notre priorité.",
          size: 14,
          weight: FontWeight.normal,
          color: Colors.black87,
          textAlign: TextAlign.left,
        ),
        const SizedBox(height: 20),
        TextUtils(text: 'CEA BOX', size: 18, weight: FontWeight.w700, color: Colors.black),
        const SizedBox(height: 20),
        infoRow(Icons.location_on, "Coopérative Dar Chorti G12, Birkhadem, Alger"),
        const SizedBox(height: 10),
        infoRow(Icons.phone, "+213 5 62683441"),
        const SizedBox(height: 10),
        infoRow(FontAwesomeIcons.whatsapp, "+33 7 58904665"),
        const SizedBox(height: 10),
        infoRow(Icons.email_outlined, "contact@cea-box.com"),
      ],
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget contactForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          buildTextField(_emailController, 'E-mail'),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: buildTextField(_firstNameController, 'Prénom')),
              const SizedBox(width: 10),
              Expanded(child: buildTextField(_lastNameController, 'Nom')),
            ],
          ),
          const SizedBox(height: 10),
          buildTextField(_locationController, 'Localisation de votre projet'),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            value: _selectedProjectType,
            decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Type de projet'),
            items: _projectTypes.map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(),
            onChanged: (value) {
              setState(() => _selectedProjectType = value!);
            },
          ),
          const SizedBox(height: 10),
          buildTextField(_phoneController, 'Numéro de téléphone (optionnel)'),
          const SizedBox(height: 10),
          buildTextField(_messageController, 'Message', maxLines: 4),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: submitForm,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              height: 55,
              width: double.infinity,
              decoration: BoxDecoration(color: const Color(0xff1D2130), borderRadius: BorderRadius.circular(12)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextUtils(size: 18, color: Colors.white, weight: FontWeight.w500, text: "Soumettre"),
                  const SizedBox(width: 8),
                  Transform.rotate(
                    angle: -pi * 4,
                    child: const Icon(Icons.arrow_forward, color: Colors.white, size: 24),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTextField(TextEditingController controller, String label, {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      validator: (value) {
        if ((label.contains('E-mail') && (value == null || !value.contains('@'))) || (label != 'Numéro de téléphone (optionnel)' && (value == null || value.isEmpty))) {
          return 'Champ requis';
        }
        return null;
      },
    );
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      print('Form submitted:');
      print('Email: ${_emailController.text}');
      print('Prénom: ${_firstNameController.text}');
      print('Nom: ${_lastNameController.text}');
      print('Localisation: ${_locationController.text}');
      print('Type: $_selectedProjectType');
      print('Téléphone: ${_phoneController.text}');
      print('Message: ${_messageController.text}');
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Message envoyé avec succès !')));
    }
  }
}

class CEAFooter extends StatelessWidget {
  const CEAFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Container(padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24), color: const Color(0xFF121217), width: double.infinity, child: isMobile ? _buildMobileLayout() : _buildDesktopLayout());
  }

  Widget _buildDesktopLayout() {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1400),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo & Description
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/logo-cea-box.png', width: 150),
                const SizedBox(height: 20),
                TextUtils(size: 16, color: Colors.white, weight: FontWeight.w400, text: 'Votre Partenaire, Rapide et Qualifié', textAlign: TextAlign.start),
                const SizedBox(height: 40),
                TextUtils(size: 14, color: Colors.white70, weight: FontWeight.w400, text: '© 2024\nTous droits réservés.', textAlign: TextAlign.start),
              ],
            ),
          ),

          const SizedBox(width: 40),

          // Liens rapides
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextUtils(size: 20, color: Colors.white, weight: FontWeight.bold, text: 'Liens rapides', textAlign: TextAlign.start),
                const SizedBox(height: 16),
                _linkItem('Coordination'),
                _linkItem('Processus Fast-Track'),
                _linkItem('À propos'),
              ],
            ),
          ),

          const SizedBox(width: 40),

          // Contact
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextUtils(size: 20, color: Colors.white, weight: FontWeight.bold, text: 'Contactez–nous', textAlign: TextAlign.start),
                const SizedBox(height: 16),
                _contactRow(Icons.email, 'contact@cea-box.com'),
                const SizedBox(height: 12),
                _contactRow(Icons.location_on, 'Coopérative Dar Chorti G12,\nBirkhadem, Alger'),
                const SizedBox(height: 12),
                _contactRow(Icons.phone, '+213 5 62683441'),
                const SizedBox(height: 12),
                _contactRow(Icons.phone_android, '+33 7 58904665'),
              ],
            ),
          ),

          const SizedBox(width: 40),

          // Social Icons
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextUtils(size: 20, color: Colors.white, weight: FontWeight.bold, text: 'Suivez–nous', textAlign: TextAlign.start),
                const SizedBox(height: 16),
                Row(children: [_socialIcon(FontAwesomeIcons.facebookF), const SizedBox(width: 16), _socialIcon(FontAwesomeIcons.linkedinIn), const SizedBox(width: 16), _socialIcon(FontAwesomeIcons.instagram)]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Logo & Description
        Center(child: Image.asset('assets/images/logo-cea-box.png', width: 130)),
        const SizedBox(height: 20),
        TextUtils(size: 16, color: Colors.white, weight: FontWeight.w400, text: 'Votre Partenaire, Rapide et Qualifié', textAlign: TextAlign.start),
        const SizedBox(height: 24),

        // Quick Links
        TextUtils(size: 18, color: Colors.white, weight: FontWeight.bold, text: 'Liens rapides', textAlign: TextAlign.start),
        const SizedBox(height: 12),
        _linkItem('Coordination'),
        _linkItem('Processus Fast-Track'),
        _linkItem('À propos'),
        const SizedBox(height: 24),

        // Contact
        TextUtils(size: 18, color: Colors.white, weight: FontWeight.bold, text: 'Contactez–nous', textAlign: TextAlign.start),
        const SizedBox(height: 12),
        _contactRow(Icons.email, 'contact@cea-box.com'),
        const SizedBox(height: 12),
        _contactRow(Icons.location_on, 'Coopérative dar Chorti G12,\nBirkhadem, Alger'),
        const SizedBox(height: 12),
        _contactRow(Icons.phone, '+213 5 62683441'),
        const SizedBox(height: 12),
        _contactRow(Icons.phone_android, '+33 758904665'),
        const SizedBox(height: 24),

        // Social Icons
        TextUtils(size: 18, color: Colors.white, weight: FontWeight.bold, text: 'Suivez–nous', textAlign: TextAlign.start),
        const SizedBox(height: 12),
        Row(children: [_socialIcon(FontAwesomeIcons.facebookF), const SizedBox(width: 12), _socialIcon(FontAwesomeIcons.linkedinIn), const SizedBox(width: 12), _socialIcon(FontAwesomeIcons.instagram)]),

        const SizedBox(height: 32),
        TextUtils(size: 14, color: Colors.white70, weight: FontWeight.w400, text: '© 2024\nTous droits réservés.', textAlign: TextAlign.start),
      ],
    );
  }

  Widget _linkItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextUtils(size: 16, color: Colors.white70, weight: FontWeight.w400, text: text, textAlign: TextAlign.start),
    );
  }

  Widget _contactRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.white70, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: TextUtils(size: 15, color: Colors.white70, weight: FontWeight.w400, text: text, textAlign: TextAlign.start),
        ),
      ],
    );
  }

  Widget _socialIcon(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(color: const Color(0xff3C6BFF), borderRadius: BorderRadius.circular(10)),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }
}

class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;
  final bool autoPlay;
  final bool showControls;

  const VideoPlayerWidget({Key? key, required this.videoUrl, this.autoPlay = false, this.showControls = true}) : super(key: key);

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();

    // Create and initialize the VideoPlayerController
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));

    // Initialize the controller and store the Future for later use
    _initializeVideoPlayerFuture = _controller.initialize().then((_) {
      // Auto-play if enabled
      if (widget.autoPlay) {
        _controller.play();
        setState(() {
          _isPlaying = true;
        });
      }

      // Set looping
      _controller.setLooping(true);

      // Listen for video state changes
      _controller.addListener(() {
        if (mounted) {
          final isPlaying = _controller.value.isPlaying;
          if (isPlaying != _isPlaying) {
            setState(() {
              _isPlaying = isPlaying;
            });
          }
        }
      });
    });
  }

  void _togglePlayPause() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        _isPlaying = false;
      } else {
        _controller.play();
        _isPlaying = true;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initializeVideoPlayerFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          // Video is initialized, show the player
          return Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller)),
                  // Play/Pause overlay button
                  if (widget.showControls)
                    GestureDetector(
                      onTap: _togglePlayPause,
                      child: Container(
                        decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), shape: BoxShape.circle),
                        padding: EdgeInsets.all(20),
                        child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white, size: 50),
                      ),
                    ),
                ],
              ),

              // Bottom controls
              if (widget.showControls) ...[
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: _togglePlayPause,
                      icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.blue, size: 32),
                    ),
                    SizedBox(width: 20),
                    Text(
                      _isPlaying ? 'Playing' : 'Paused',
                      style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ],
          );
        } else if (snapshot.hasError) {
          return Container(
            height: 200,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, color: Colors.red, size: 48),
                  SizedBox(height: 16),
                  Text('Error loading video', style: TextStyle(color: Colors.red, fontSize: 16)),
                  SizedBox(height: 8),
                  Text(
                    'URL: ${widget.videoUrl}',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        } else {
          // Show loading spinner while initializing
          return Container(
            height: 200,
            child: Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [CircularProgressIndicator(), SizedBox(height: 16), Text('Loading video...')]),
            ),
          );
        }
      },
    );
  }
}
