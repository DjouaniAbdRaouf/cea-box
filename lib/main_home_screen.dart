// ignore_for_file: library_private_types_in_public_api

import 'dart:async';
import 'dart:math';
import 'package:ceabox/core/device_responsive.dart';
import 'package:ceabox/sections/desktop/coordination_section.dart';
import 'package:ceabox/sections/mobile/coordination_section_mobile.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ceabox/core/const.dart';
import 'package:ceabox/helpers/text_utils.dart';
import 'package:ceabox/kanding_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController scrollController = ScrollController();
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    final heroKey = GlobalKey();
    final coordinationKey = GlobalKey();
    final processKey = GlobalKey();
    final aboutKey = GlobalKey();
    final contactKey = GlobalKey();

    void scrollTo(GlobalKey key) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final context = key.currentContext;
        // Ensure the context is valid before scrolling
        debugPrint('Start  scrolling to sections');
        if (context != null) {
          debugPrint('Scrolling to ${key.toString()}');
          Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
        }
      });
    }

    void _onMenuTap(String sectionId) {
      debugPrint('Scrolling to ${key.toString()}');
      Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
    }

    return Scaffold(
      key: scaffoldKey,
      endDrawer: ResponsiveLayout.isMobile(context) ? TopAppBarDrawer(onMenuTap: _onMenuTap) : null,
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          children: [
            // 🏗 Hero Section
            Stack(
              key: heroKey,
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
                //  TopAppBar pinned to the top
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: TopAppBar(
                    onMenuTap: (String section) {
                      switch (section) {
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
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            // 🧱 Description + Video
            Padding(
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
                      Expanded(
                        child: Container(
                          height: 400,
                          color: Colors.grey[800],
                          alignment: Alignment.center,
                          child: Icon(Icons.play_circle_fill, size: 64, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 100),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              height: 200,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: Colors.white),
              child: TextUtils(size: 32, color: AppColors.black, weight: FontWeight.w400, text: "Coordination"),
            ),
            // 🔄 Coordination Section
            Container(key: coordinationKey, color: Colors.white, height: ResponsiveLayout.isMobile(context) ? 1100 : 600, width: double.infinity, child: ResponsiveLayout.isMobile(context) ? CoordinationSectionMobile() : CoordinationSection()),
            Container(
              width: double.infinity,
              height: 200,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: Colors.white),
              child: TextUtils(size: 32, color: AppColors.black, weight: FontWeight.w400, text: "Processus Fast-Track"),
            ),
            // 🧩 Fast-Track Process Section
            LeanSection(),
            // 🏢 About Section
            Container(
              width: double.infinity,
              height: 200,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: Colors.white),
              child: TextUtils(size: 32, color: AppColors.black, weight: FontWeight.w400, text: "A propos "),
            ),
            // 📚 About Me (BAYA)
            AboutMe(aboutKey: aboutKey),
            // 💬 Contact Form
            ContactSection(contactKey: contactKey),

            // Container(
            //   key: contactKey,
            //   color: const Color(0xfff2f0ec),
            //   padding: const EdgeInsets.all(24.0),
            //   width: double.infinity,
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       TextUtils(size: 18, color: Colors.black, weight: FontWeight.bold, text: 'Envoyez-nous un message'),
            //       const SizedBox(height: 12),
            //       TextField(decoration: _inputDecoration('E-mail')),
            //       TextField(decoration: _inputDecoration('Prénom')),
            //       TextField(decoration: _inputDecoration('Nom')),
            //       TextField(decoration: _inputDecoration('Téléphone')),
            //       TextField(decoration: _inputDecoration('Localisation du votre chantier')),
            //       TextField(decoration: _inputDecoration('Type de projet')),
            //       TextField(decoration: _inputDecoration('Message'), maxLines: 4),
            //       const SizedBox(height: 12),
            //       ElevatedButton(onPressed: () {}, child: const Text('Soumettre')),
            //     ],
            //   ),
            // ),
            const SizedBox(height: 60),

            // 📞 Footer
            CEAFooter(),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      border: const OutlineInputBorder(),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      hintStyle: const TextStyle(color: Colors.black54),
    );
  }
}

class AboutMe extends StatelessWidget {
  const AboutMe({super.key, required this.aboutKey});

  final GlobalKey<State<StatefulWidget>> aboutKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: aboutKey,
      color: Colors.black,
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextUtils(size: 28, color: const Color(0xffBED7D3), weight: FontWeight.bold, text: '  Un parcours transversal atypique en Designe et en Travaux'),
          const SizedBox(height: 24),
          Row(
            children: [
              Spacer(),
              Align(
                alignment: Alignment.centerLeft,
                child: TextUtils(size: 24, color: const Color(0xffBED7D3), textAlign: TextAlign.start, weight: FontWeight.w400, text: "Baya BENZINEB Architecte,\nDocteur de l'université de France 46 ans,\nFranco-algérienne,"),
              ),
              Spacer(flex: 2),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(),
              // Image à gauche
              Container(
                width: 160,
                height: 260,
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
          Row(
            children: [
              Spacer(flex: 3),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24),
                height: 55,
                decoration: BoxDecoration(color: Color(0xff1D2130), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    TextUtils(size: 18, color: AppColors.white, weight: FontWeight.w500, text: "Découvrez quelques projets"),
                    Transform.rotate(
                      angle: -pi * 4,
                      child: Icon(Icons.arrow_forward, color: AppColors.white, size: 24),
                    ),
                  ],
                ),
              ),
              Spacer(flex: 1),
            ],
          ),
          SizedBox(height: 24),
          ComponentContainer(),
          SizedBox(height: 24),
          // Caroussel for projects inside about me
          TextUtils(size: 32, textAlign: TextAlign.center, color: AppColors.white, weight: FontWeight.bold, text: 'Quelques projets marquants du parcours'),
          SizedBox(height: 24),
          VerticalCarouselMobile(),
        ],
      ),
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
          : Row(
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
      if (mounted) {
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

    return SafeArea(
      child: Center(
        child: Column(
          children: [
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

// class VerticalCarouselWithTitle extends StatefulWidget {
//   const VerticalCarouselWithTitle({super.key});

//   @override
//   _VerticalCarouselWithTitleState createState() => _VerticalCarouselWithTitleState();
// }

// class _VerticalCarouselWithTitleState extends State<VerticalCarouselWithTitle> {
//   late final PageController _controller;
//   late final Timer _autoScrollTimer;

//   final List<Map<String, String>> items = [
//     {'image': 'assets/images/project-1.png', 'title': '◊ Parlement Européen du Luxembourg  05 /2022 – 07 / 2023'},
//     {'image': 'assets/images/project-2.png', 'title': '◊ Hôtel Présidentiel ARKADAG, Achgabat, Turkménistan,10 /2019 – 04 / 2022'},
//     {'image': 'assets/images/project-3.png', 'title': '◊ La tribune du Gouvernement, Achgabat, turkménistan,10/2018- 09 / 2019'},
//     {'image': 'assets/images/project-4.png', 'title': '◊ Hippodrome de Paris Longchamp, Paris, France, 06 / 2017 – 09/ 2018'},
//     {'image': 'assets/images/project-5.png', 'title': '◊ Palais de justice de Paris, Paris, France, 01 / 2015 – 05 / 2017'},
//   ];

//   int _currentIndex = 1000;

//   @override
//   void initState() {
//     super.initState();
//     _controller = PageController(initialPage: _currentIndex);

//     // Start auto-scroll every 4 seconds
//     _autoScrollTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
//       _currentIndex++;
//       _controller.animateToPage(_currentIndex, duration: const Duration(milliseconds: 600), curve: Curves.fastLinearToSlowEaseIn);
//     });
//   }

//   @override
//   void dispose() {
//     _autoScrollTimer.cancel();
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final actualIndex = _currentIndex % items.length;

//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Container(
//           decoration: BoxDecoration(color: const Color(0xffBED7D3), borderRadius: BorderRadius.circular(12)),
//           height: 600,
//           width: MediaQuery.of(context).size.width * 0.7,
//           child: PageView.builder(
//             scrollDirection: Axis.vertical,
//             controller: _controller,
//             onPageChanged: (index) {
//               setState(() {
//                 _currentIndex = index;
//               });
//             },
//             itemBuilder: (context, index) {
//               final current = items[index % items.length];
//               return Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     height: 450,
//                     width: MediaQuery.of(context).size.width * 0.6,
//                     margin: const EdgeInsets.symmetric(horizontal: 24),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(16),
//                       image: DecorationImage(image: AssetImage(current['image']!), fit: BoxFit.fill),
//                     ),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: 16),
// Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 24),
//   child: Text(
//     items[actualIndex]['title']!,
//     textAlign: TextAlign.center,
//     style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
//   ),
// ),
//       ],
//     );
//   }
// }

class ComponentContainer extends StatelessWidget {
  const ComponentContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(16)),
      child: Row(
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
  const ContactSection({super.key, required this.contactKey});

  final GlobalKey<State<StatefulWidget>> contactKey;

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
          key: widget.contactKey,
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
                      : Row(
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
        infoRow(Icons.location_on, "Coopérative dar Chorti G12, Birkhadem, Alger"),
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

// class ContactSection extends StatefulWidget {
//   const ContactSection({super.key, required this.contactKey});

//   final GlobalKey<State<StatefulWidget>> contactKey;

//   @override
//   State<ContactSection> createState() => _ContactSectionState();
// }

// class _ContactSectionState extends State<ContactSection> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _firstNameController = TextEditingController();
//   final _lastNameController = TextEditingController();
//   final _locationController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _messageController = TextEditingController();
//   String _selectedProjectType = 'Construction neuve';

//   final List<String> _projectTypes = ['Construction neuve', 'Réhabilitation', 'Extension'];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       key: widget.contactKey,
//       height: 700,
//       width: double.infinity,
//       child: Stack(
//         fit: StackFit.expand,
//         children: [
//           Positioned(bottom: 50, left: 50, child: Image.asset('assets/images/hello.png', fit: BoxFit.cover, width: 380, height: 300)),
//           Container(
//             color: Colors.white.withOpacity(0.9),
//             padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
//             child: Row(
//               children: [
//                 /// LEFT SIDE – Contact Info
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       TextUtils(text: 'Bienvenue sur notre\ncentre d’assistance !', size: 24, weight: FontWeight.bold, color: Colors.black, textAlign: TextAlign.left),
//                       const SizedBox(height: 20),
//                       TextUtils(
//                         text:
//                             "Notre équipe d’experts est à votre écoute. Que vous ayez des questions, ou que vous souhaitiez démarrer votre projet, remplissez le formulaire ou utilisez les coordonnées fournies pour nous contacter.\nVotre satisfaction est notre priorité.",
//                         size: 14,
//                         weight: FontWeight.normal,
//                         color: Colors.black87,
//                         textAlign: TextAlign.left,
//                       ),
//                       const SizedBox(height: 20),
//                       TextUtils(text: 'CEA BOX', size: 18, weight: FontWeight.w700, color: Colors.black),
//                       const SizedBox(height: 20),
//                       Row(
//                         children: const [
//                           Icon(Icons.location_on),
//                           SizedBox(width: 8),
//                           Expanded(child: Text("Coopérative dar Chorti G12, Birkhadem, Alger")),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       Row(children: const [Icon(Icons.phone), SizedBox(width: 8), Text("+213 5 62683441")]),
//                       const SizedBox(height: 10),
//                       Row(children: const [Icon(FontAwesomeIcons.whatsapp), SizedBox(width: 8), Text("+33 7 58904665")]),
//                       const SizedBox(height: 10),
//                       Row(children: const [Icon(Icons.email_outlined), SizedBox(width: 8), Text("contact@cea-box.com")]),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(width: 40),

//                 /// RIGHT SIDE – Contact Form
//                 Expanded(
//                   child: Form(
//                     key: _formKey,
//                     child: Column(
//                       children: [
//                         buildTextField(_emailController, 'E-mail'),
//                         const SizedBox(height: 10),
//                         Row(
//                           children: [
//                             Expanded(child: buildTextField(_firstNameController, 'Prénom')),
//                             const SizedBox(width: 10),
//                             Expanded(child: buildTextField(_lastNameController, 'Nom')),
//                           ],
//                         ),
//                         const SizedBox(height: 10),
//                         buildTextField(_locationController, 'Localisation de votre projet'),
//                         const SizedBox(height: 10),

//                         /// Dropdown
//                         DropdownButtonFormField<String>(
//                           value: _selectedProjectType,
//                           decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Type de projet'),
//                           items: _projectTypes.map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(),
//                           onChanged: (value) {
//                             setState(() => _selectedProjectType = value!);
//                           },
//                         ),

//                         const SizedBox(height: 10),
//                         buildTextField(_phoneController, 'Numéro de téléphone (optionnel)'),
//                         const SizedBox(height: 10),
//                         buildTextField(_messageController, 'Message', maxLines: 4),
//                         const SizedBox(height: 20),

//                         /// Submit Button
//                         GestureDetector(
//                           onTap: submitForm,
//                           child: Container(
//                             padding: EdgeInsets.symmetric(horizontal: 24),
//                             height: 55,
//                             decoration: BoxDecoration(color: Color(0xff1D2130), borderRadius: BorderRadius.circular(12)),
//                             child: Row(
//                               children: [
//                                 TextUtils(size: 18, color: AppColors.white, weight: FontWeight.w500, text: "Soumettre"),
//                                 Transform.rotate(
//                                   angle: -pi * 4,
//                                   child: Icon(Icons.arrow_forward, color: AppColors.white, size: 24),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// Helper for Input Fields
//   Widget buildTextField(TextEditingController controller, String label, {int maxLines = 1}) {
//     return TextFormField(
//       controller: controller,
//       maxLines: maxLines,
//       decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
//       validator: (value) {
//         if ((label.contains('E-mail') && (value == null || !value.contains('@'))) || (label != 'Numéro de téléphone (optionnel)' && (value == null || value.isEmpty))) {
//           return 'Champ requis';
//         }
//         return null;
//       },
//     );
//   }

//   /// Submit Logic
//   void submitForm() {
//     if (_formKey.currentState!.validate()) {
//       // Simulate form submission
//       print('Form submitted:');
//       print('Email: ${_emailController.text}');
//       print('Prénom: ${_firstNameController.text}');
//       print('Nom: ${_lastNameController.text}');
//       print('Localisation: ${_locationController.text}');
//       print('Type: $_selectedProjectType');
//       print('Téléphone: ${_phoneController.text}');
//       print('Message: ${_messageController.text}');
//       // You can add your API call here.
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Message envoyé avec succès !')));
//     }
//   }
// }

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
                _contactRow(Icons.location_on, 'Coopérative dar Chorti G12,\nBirkhadem, Alger'),
                const SizedBox(height: 12),
                _contactRow(Icons.phone, '+213 5 62683441'),
                const SizedBox(height: 12),
                _contactRow(Icons.phone_android, '+33 758904665'),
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

// class CEAFooter extends StatelessWidget {
//   const CEAFooter({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final isMobile = MediaQuery.of(context).size.width < 700;

//     return Container(padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24), color: const Color(0xFF121217), width: double.infinity, child: isMobile ? _buildMobileLayout() : _buildDesktopLayout());
//   }

//   Widget _buildDesktopLayout() {
//     return ConstrainedBox(
//       constraints: const BoxConstraints(maxWidth: 1400),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           // Logo & Description
//           Expanded(
//             flex: 2,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Image.asset('assets/images/logo-cea-box.png', width: 150),
//                 const SizedBox(height: 20),
//                 TextUtils(size: 16, color: Colors.white, weight: FontWeight.w400, text: 'Votre Partenaire, Rapide et Qualifié', textAlign: TextAlign.start),
//                 const SizedBox(height: 40),
//                 TextUtils(size: 14, color: Colors.white70, weight: FontWeight.w400, text: '© 2024\nTous droits réservés.', textAlign: TextAlign.start),
//               ],
//             ),
//           ),

//           const SizedBox(width: 40),

//           // Liens rapides
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 TextUtils(size: 20, color: Colors.white, weight: FontWeight.bold, text: 'Liens rapides', textAlign: TextAlign.start),
//                 const SizedBox(height: 16),
//                 _linkItem('Coordination'),
//                 _linkItem('Processus Fast-Track'),
//                 _linkItem('À propos'),
//               ],
//             ),
//           ),

//           const SizedBox(width: 40),

//           // Contact
//           Expanded(
//             flex: 2,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 TextUtils(size: 20, color: Colors.white, weight: FontWeight.bold, text: 'Contactez–nous', textAlign: TextAlign.start),
//                 const SizedBox(height: 16),
//                 _contactRow(Icons.email, 'contact@cea-box.com'),
//                 const SizedBox(height: 12),
//                 _contactRow(Icons.location_on, 'Coopérative dar Chorti G12,\nBirkhadem, Alger'),
//                 const SizedBox(height: 12),
//                 _contactRow(Icons.phone, '+213 5 62683441'),
//                 const SizedBox(height: 12),
//                 _contactRow(Icons.phone_android, '+33 758904665'),
//               ],
//             ),
//           ),

//           const SizedBox(width: 40),

//           // Social Icons
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 TextUtils(size: 20, color: Colors.white, weight: FontWeight.bold, text: 'Suivez–nous', textAlign: TextAlign.start),
//                 const SizedBox(height: 16),
//                 Row(children: [_socialIcon(FontAwesomeIcons.facebookF), const SizedBox(width: 16), _socialIcon(FontAwesomeIcons.linkedinIn), const SizedBox(width: 16), _socialIcon(FontAwesomeIcons.instagram)]),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMobileLayout() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildDesktopLayout(), // For simplicity; you can create a proper vertical layout later
//       ],
//     );
//   }

//   Widget _linkItem(String text) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8),
//       child: TextUtils(size: 16, color: Colors.white70, weight: FontWeight.w400, text: text, textAlign: TextAlign.start),
//     );
//   }

//   Widget _contactRow(IconData icon, String text) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, color: Colors.white70, size: 18),
//         const SizedBox(width: 8),
//         Expanded(
//           child: TextUtils(size: 15, color: Colors.white70, weight: FontWeight.w400, text: text, textAlign: TextAlign.start),
//         ),
//       ],
//     );
//   }

//   Widget _socialIcon(IconData icon) {
//     return Container(
//       width: 45,
//       height: 45,
//       decoration: BoxDecoration(color: const Color(0xff3C6BFF), borderRadius: BorderRadius.circular(12)),
//       child: Icon(icon, color: Colors.white, size: 20),
//     );
//   }
// }
