import 'package:flutter/material.dart';

import '../../core/widgets/retro_widgets.dart';
import 'history_timeline_page.dart';

/// Page « Qu'est-ce que COBOL ? » : introduction extrêmement pédagogique.
class WhatIsCobolPage extends StatelessWidget {
  const WhatIsCobolPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Qu\u2019est-ce que COBOL ?')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          RetroPanel(
            title: 'COBOL : un langage né pour les affaires',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RetroText(
                  '**COBOL** signifie **CO**mmon **B**usiness **O**riented '
                  '**L**anguage : un langage commun, orienté vers la gestion '
                  'des entreprises. Il a été créé pour que les applications '
                  'commerciales puissent être écrites, lues et maintenues par '
                  'des gens normaux, pas seulement par des ingénieurs. C\u2019est '
                  'l\u2019un des plus anciens langages de programmation encore '
                  'utilisés aujourd\u2019hui.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          RetroPanel(
            title: 'Pourquoi ce langage a-t-il été créé ?',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Fact(
                  icon: Icons.monetization_on_outlined,
                  text:
                      'Dans les années 1950, la programmation coûtait une fortune : '
                      'chaque ordinateur avait son langage, souvent incompréhensible, '
                      'et tout était à refaire pour chaque machine.',
                ),
                _Fact(
                  icon: Icons.public,
                  text:
                      'Les entreprises (banques, assurances, administrations) '
                      'voulaient des programmes portables d\u2019une machine à '
                      'l\u2019autre et lisibles par leurs équipes métier.',
                ),
                _Fact(
                  icon: Icons.auto_awesome,
                  text:
                      'COBOL visait la lisibilité : du quasi-anglais, avec des '
                      'phrases comme `ADD TAXE TO TOTAL`.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          RetroPanel(
            title: 'Le contexte des années 1950',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RetroText(
                  'Les ordinateurs occupaient des salles entières, se '
                  'programmaient en langage machine ou en assembleur (des '
                  'codes proches du matériel), et les « programmeuses » et '
                  '« programmeurs » étaient rares et très chers. Les grandes '
                  'organisations commençaient à automatiser la paie, les '
                  'factures et la comptabilité.\n'
                  'C\u2019est dans ce monde que l\u2019idée d\u2019un langage de haut '
                  'niveau, commun et orienté gestion, a fait son chemin.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          RetroPanel(
            title: 'Grace Hopper, une pionnière',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Fact(
                  icon: Icons.female,
                  text:
                      'Grace Hopper (1906-1992), mathématicienne et officier '
                      'de la marine américaine, a développé dès 1951-1952 les '
                      'premiers compilateurs (A-0, puis FLOW-MATIC), des '
                      'programmes capables de traduire un langage proche de '
                      'l\u2019anglais vers la machine.',
                ),
                _Fact(
                  icon: Icons.lightbulb_outline,
                  text:
                      'Elle a défendu l\u2019idée que le langage doit être compris '
                      'par les humains, et a contribué activement aux travaux '
                      'qui ont mené à COBOL.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          RetroPanel(
            title: 'CODASYL et la naissance de COBOL',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RetroText(
                  'En **1959**, un groupe de travail rassemblant industriels, '
                  'militaires et universités — appelé **CODASYL** (Conference '
                  'on Data Systems Languages) — est créé pour concevoir un '
                  'langage commun de gestion. Grace Hopper en est une '
                  'inspiratrice centrale.\n'
                  'Les **premières spécifications** de COBOL sont publiées en '
                  '**1960**, et les premiers compilateurs apparaissent dès '
                  '**1960-1961**. Le langage est ensuite **standardisé** '
                  '(ANSI) à partir de 1968, ce qui garantit que le même '
                  'programme fonctionne chez différents constructeurs.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          RetroPanel(
            title: 'COBOL dans les entreprises',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Fact(
                  icon: Icons.account_balance,
                  text:
                      '**Banques** : comptes, virements, intérêts, cartes, '
                      'paiements… des milliards de transactions quotidiennes.',
                ),
                _Fact(
                  icon: Icons.health_and_safety_outlined,
                  text:
                      '**Assurances** : contrats, primes, sinistres, '
                      'remboursements.',
                ),
                _Fact(
                  icon: Icons.apartment,
                  text:
                      '**Administrations** : impôts, sécurité sociale, '
                      'fichiers d\u2019état civil, paie des fonctionnaires.',
                ),
                _Fact(
                  icon: Icons.memory,
                  text:
                      '**Mainframes** : COBOL reste la langue principale des '
                      'grands ordinateurs centraux (IBM Z) qui font tourner '
                      'ces systèmes.',
                ),
                _Fact(
                  icon: Icons.history_edu,
                  text:
                      '**Systèmes historiques** : des dizaines de milliards de '
                      'lignes de COBOL tournent encore chaque jour. La '
                      '**maintenance** de ces systèmes est un métier très '
                      'demandé et très bien rémunéré.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          RetroPanel(
            title: 'COBOL aujourd\u2019hui',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RetroText(
                  'COBOL ne cesse pas de vivre : il est régulièrement '
                  '**standardisé** (COBOL 2002, 2014, et la révision 2023), '
                  'il évolue vers les services web et le cloud, et il '
                  'continue d\u2019alimenter la plupart des transactions '
                  'bancaires mondiales. Apprendre COBOL, c\u2019est apprendre '
                  'un langage moderne… et investir dans un savoir très '
                  'demandé.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const HistoryTimelinePage()),
              ),
              icon: const Icon(Icons.timeline),
              label: const Text('Explorer la frise historique'),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: scheme.primary),
          const SizedBox(width: 10),
          Expanded(child: RetroText(text)),
        ],
      ),
    );
  }
}
