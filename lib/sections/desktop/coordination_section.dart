// COORDINATION SECTION
import 'package:ceabox/core/const.dart';
import 'package:ceabox/helpers/text_utils.dart';
import 'package:flutter/material.dart';

class CoordinationSection extends StatelessWidget {
  const CoordinationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background image
        Positioned.fill(child: Image.asset('assets/images/mask.png', fit: BoxFit.fill)),
        // Title with RichText
        Positioned(
          right: 40,
          top: 40,
          child: SizedBox(
            width: MediaQuery.of(context).size.width * .6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  textAlign: TextAlign.start,
                  text: TextSpan(
                    style: const TextStyle(fontSize: 28, color: Colors.black, fontWeight: FontWeight.bold),
                    children: [
                      const TextSpan(text: 'Faire bien du '),
                      TextSpan(
                        text: 'premier coup ,',
                        style: TextStyle(backgroundColor: const Color(0xFFB87B5D), color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      const TextSpan(text: ' faire mieux la '),
                      TextSpan(
                        text: 'prochaine fois !',
                        style: TextStyle(backgroundColor: const Color(0xFFB87B5D), color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                TextUtils(
                  size: 22,
                  color: AppColors.black,
                  weight: FontWeight.w400,
                  textAlign: TextAlign.start,
                  maxLine: 30,
                  text:
                      "Afin d’optimiser les processus, réduire les erreurs et donc les pertes et améliorer à la fois l’efficacité opérationnelle et la qualité des livrables, la coordination de tous les corps de métier se révèle essentiel quel que soit dans la phase Etude ou dans la phase de Production. Nos équipes, tous lots confondus, organisent des micros réunions journalières de coordination internes et des réunions hebdomadaire externes avec l’ensemble de nos sous-traitants. Le but de ces réunions est de faire un état du jour J avec les responsables des lots / zones et aussi un état de la semaine S-1 avec ses éventuels points de blocage. Le but de ces réunions est aussi d’évoquer le planning du lendemain et celui de la semaine en cours en prenant en compte les données de la journée en question et celles de la semaine précédente. Cette démarche collaborative qui nous permet d’impliquer tous les intervenants, internes et externes, dans le vie du projet a pour but d’accroître la productivité globale et d’éviter les pertes d’informations. ",
                ),
              ],
            ),
          ),
        ),
        // Content
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image list on the left
              SizedBox(
                height: 500,
                child: Stack(
                  children: [
                    Positioned(left: 80, top: 0, child: RoundedImage('assets/images/coordination-1.png')),
                    Positioned(left: 140, top: 100, child: RoundedImage('assets/images/coordination-2.png')),
                    Positioned(left: 80, top: 200, child: RoundedImage('assets/images/coordination-3.png')),
                    Positioned(left: 140, top: 300, child: RoundedImage('assets/images/coordination-4.png')),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }
}

class RoundedImage extends StatelessWidget {
  final String path;

  const RoundedImage(this.path, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 32),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Image.asset(path, width: 300, height: 90, fit: BoxFit.cover),
      ),
    );
  }
}
