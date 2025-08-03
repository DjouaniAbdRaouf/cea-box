import 'package:ceabox/core/const.dart';
import 'package:ceabox/helpers/text_utils.dart';
import 'package:flutter/material.dart';

class CoordinationSectionMobile extends StatelessWidget {
  const CoordinationSectionMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          // Background
          Positioned.fill(child: Image.asset('assets/images/mask.png', fit: BoxFit.cover)),

          // Foreground content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                RichText(
                  textAlign: TextAlign.start,
                  text: TextSpan(
                    style: const TextStyle(fontSize: 22, color: Colors.black, fontWeight: FontWeight.bold),
                    children: [
                      const TextSpan(text: 'Faire bien du '),
                      TextSpan(
                        text: 'premier coup ,',
                        style: TextStyle(backgroundColor: const Color(0xFFB87B5D), color: Colors.white),
                      ),
                      const TextSpan(text: ' faire mieux la '),
                      TextSpan(
                        text: 'prochaine fois !',
                        style: TextStyle(backgroundColor: const Color(0xFFB87B5D), color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Image list in vertical order
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    RoundedImage('assets/images/coordination-1.png'),
                    SizedBox(height: 16),
                    RoundedImage('assets/images/coordination-2.png'),
                    SizedBox(height: 16),
                    RoundedImage('assets/images/coordination-3.png'),
                    SizedBox(height: 16),
                    RoundedImage('assets/images/coordination-4.png'),
                  ],
                ),
                const SizedBox(height: 32),

                // Description
                TextUtils(
                  size: 16,
                  color: AppColors.black,
                  weight: FontWeight.w400,
                  textAlign: TextAlign.start,
                  maxLine: 100,
                  text:
                      "Afin d’optimiser les processus, réduire les erreurs et donc les pertes et améliorer à la fois l’efficacité opérationnelle et la qualité des livrables, la coordination de tous les corps de métier se révèle essentiel quel que soit dans la phase Etude ou dans la phase de Production. Nos équipes, tous lots confondus, organisent des micros réunions journalières de coordination internes et des réunions hebdomadaire externes avec l’ensemble de nos sous-traitants. Le but de ces réunions est de faire un état du jour J avec les responsables des lots / zones et aussi un état de la semaine S-1 avec ses éventuels points de blocage. Le but de ces réunions est aussi d’évoquer le planning du lendemain et celui de la semaine en cours en prenant en compte les données de la journée en question et celles de la semaine précédente. Cette démarche collaborative qui nous permet d’impliquer tous les intervenants, internes et externes, dans le vie du projet a pour but d’accroître la productivité globale et d’éviter les pertes d’informations.",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RoundedImage extends StatelessWidget {
  final String path;

  const RoundedImage(this.path, {super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(40),
      child: Image.asset(path, width: double.infinity, height: 100, fit: BoxFit.cover),
    );
  }
}
