import 'dart:math';

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MonJeu());
}

// COULEURS
const fond = Color(0xFFFFF8FD);
const lavande = Color(0xFFF0E6FF);
const violet = Color(0xFF9B5DE5);
const rose = Color(0xFFFF70A6);
const turquoise = Color(0xFF55DDE0);
const jaune = Color(0xFFFFD166);
const texte = Color(0xFF44345C);

// APPLICATION
class MonJeu extends StatelessWidget {
  const MonJeu({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Le Grand Pendu',
      theme: ThemeData(
        scaffoldBackgroundColor: fond,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(seedColor: violet),
      ),
      home: const Accueil(),
    );
  }
}

// PAGE D'ACCUEIL
class Accueil extends StatelessWidget {
  const Accueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFE8F1), Color(0xFFEDE2FF), Color(0xFFE0FAFA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.sentiment_very_satisfied,
                    size: 85,
                    color: violet,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'LE GRAND PENDU',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: violet,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Teste ton intelligence et trouve le mot mystère !',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: texte),
                  ),
                  const SizedBox(height: 35),
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: violet.withValues(alpha: 0.15),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Column(
                      children: [
                        Text('🎯', style: TextStyle(fontSize: 65)),
                        SizedBox(height: 10),
                        Text(
                          'Prêt à relever le défi ?',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: texte,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Devine les lettres avant que le pendu ne soit terminé.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: texte, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  bouton(
                    texteBouton: 'COMMENCER À JOUER',
                    couleur: violet,
                    icone: Icons.play_arrow,
                    action: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChoixNiveau(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 15),
                  bouton(
                    texteBouton: 'VOIR LES RÈGLES',
                    couleur: rose,
                    icone: Icons.menu_book,
                    action: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Regles()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// BOUTON PERSONNALISE
Widget bouton({
  required String texteBouton,
  required Color couleur,
  required IconData icone,
  required VoidCallback action,
}) {
  return SizedBox(
    width: double.infinity,
    height: 58,
    child: ElevatedButton.icon(
      onPressed: action,
      icon: Icon(icone, color: Colors.white),
      label: Text(
        texteBouton,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: couleur,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    ),
  );
}

// PAGE DES REGLES
class Regles extends StatelessWidget {
  const Regles({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Les règles du jeu'),
        backgroundColor: lavande,
        foregroundColor: violet,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const Text('📖', style: TextStyle(fontSize: 65)),
            const SizedBox(height: 15),
            const Text(
              'COMMENT JOUER ?',
              style: TextStyle(
                fontSize: 24,
                color: violet,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            carteRegle('1. Choisis un niveau de difficulté.', Icons.flag, rose),
            carteRegle(
              '2. Un mot mystère est choisi au hasard.',
              Icons.help_outline,
              violet,
            ),
            carteRegle(
              '3. Sélectionne les lettres avec le clavier.',
              Icons.keyboard,
              turquoise,
            ),
            carteRegle(
              '4. Tu as droit à 6 erreurs maximum.',
              Icons.favorite,
              rose,
            ),
            carteRegle(
              '5. Tu peux utiliser un indice une seule fois.',
              Icons.lightbulb,
              jaune,
            ),
            carteRegle(
              '6. Trouve le mot pour gagner la partie !',
              Icons.emoji_events,
              violet,
            ),
            const SizedBox(height: 20),
            const Text(
              'BARÈME DES POINTS',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: violet,
              ),
            ),
            const SizedBox(height: 12),
            carteRegle(
              '+10 points pour une bonne lettre',
              Icons.add_circle,
              turquoise,
            ),
            carteRegle(
              '-5 points pour une mauvaise lettre',
              Icons.remove_circle,
              rose,
            ),
            carteRegle('+50 points pour une victoire', Icons.star, jaune),
            carteRegle(
              '-20 points pour utiliser un indice',
              Icons.lightbulb,
              violet,
            ),
          ],
        ),
      ),
    );
  }
}

Widget carteRegle(String message, IconData icone, Color couleur) {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
      border: Border.all(color: couleur.withValues(alpha: 0.4)),
    ),
    child: Row(
      children: [
        Icon(icone, color: couleur, size: 27),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            message,
            style: const TextStyle(
              color: texte,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}

// CHOIX DU NIVEAU
class ChoixNiveau extends StatelessWidget {
  const ChoixNiveau({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choisir un niveau'),
        backgroundColor: lavande,
        foregroundColor: violet,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('🎮', style: TextStyle(fontSize: 75)),
                    const SizedBox(height: 15),
                    const Text(
                      'À TOI DE CHOISIR !',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: violet,
                      ),
                    ),
                    const SizedBox(height: 30),
                    boutonNiveau(context, 'FACILE', 'Mots courts', turquoise),
                    const SizedBox(height: 18),
                    boutonNiveau(
                      context,
                      'MOYEN',
                      'Mots intermédiaires',
                      jaune,
                    ),
                    const SizedBox(height: 18),
                    boutonNiveau(context, 'DIFFICILE', 'Mots plus longs', rose),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget boutonNiveau(
    BuildContext context,
    String niveau,
    String description,
    Color couleur,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 85,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Jeu(niveau: niveau)),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: couleur,
          foregroundColor: texte,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          elevation: 4,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              niveau,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(description),
          ],
        ),
      ),
    );
  }
}

// PAGE DU JEU
class Jeu extends StatefulWidget {
  final String niveau;

  const Jeu({super.key, required this.niveau});

  @override
  State<Jeu> createState() => _JeuState();
}

class _JeuState extends State<Jeu> {
  final Random hasard = Random();
  final List<String> lettres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('');

  final List<String> motsFaciles = [
    'CHAT',
    'LIVRE',
    'POMME',
    'TABLE',
    'SOLEIL',
    'FLEUR',
  ];

  final List<String> motsMoyens = [
    'CLAVIER',
    'FLUTTER',
    'INTERNET',
    'PROGRAMME',
  ];

  final List<String> motsDifficiles = [
    'PROGRAMMATION',
    'DEVELOPPEUR',
    'ORDINATEUR',
    'ALGORITHME',
  ];

  late String mot;
  List<String> lettresChoisies = [];

  int erreurs = 0;
  int score = 0;
  bool indiceUtilise = false;
  bool partieTerminee = false;

  @override
  void initState() {
    super.initState();
    choisirMot();
  }

  void choisirMot() {
    List<String> liste;

    if (widget.niveau == 'FACILE') {
      liste = motsFaciles;
    } else if (widget.niveau == 'MOYEN') {
      liste = motsMoyens;
    } else {
      liste = motsDifficiles;
    }

    mot = liste[hasard.nextInt(liste.length)];
  }

  void choisirLettre(String lettre) {
    if (partieTerminee || lettresChoisies.contains(lettre)) return;

    setState(() {
      lettresChoisies.add(lettre);

      if (mot.contains(lettre)) {
        score += 10;
      } else {
        erreurs++;
        score = max(0, score - 5);
      }
    });

    verifierFin();
  }

  void verifierFin() {
    bool gagne = mot
        .split('')
        .every((lettre) => lettresChoisies.contains(lettre));

    if (gagne) {
      terminer(true);
    } else if (erreurs >= 6) {
      terminer(false);
    }
  }

  void terminer(bool gagne) {
    if (partieTerminee) return;

    setState(() {
      partieTerminee = true;

      if (gagne) {
        score += 50;
      }
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Resultat(
          gagne: gagne,
          mot: mot,
          score: score,
          niveau: widget.niveau,
        ),
      ),
    );
  }

  void utiliserIndice() {
    if (indiceUtilise || partieTerminee) return;

    List<String> lettresDisponibles = mot
        .split('')
        .where((lettre) => !lettresChoisies.contains(lettre))
        .toSet()
        .toList();

    if (lettresDisponibles.isEmpty) return;

    String lettre =
        lettresDisponibles[hasard.nextInt(lettresDisponibles.length)];

    setState(() {
      indiceUtilise = true;
      lettresChoisies.add(lettre);
      score = max(0, score - 20);
    });

    verifierFin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Le Grand Pendu'),
        backgroundColor: lavande,
        foregroundColor: violet,
        actions: [
          IconButton(
            tooltip: 'Accueil',
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const Accueil()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                infoJeu('NIVEAU', widget.niveau, violet),
                const SizedBox(width: 10),
                infoJeu('SCORE', '$score pts', rose),
                const SizedBox(width: 10),
                infoJeu('ERREURS', '$erreurs / 6', turquoise),
              ],
            ),
            const SizedBox(height: 18),

            // DESSIN DU NOUVEAU PERSONNAGE
            Container(
              width: double.infinity,
              height: 210,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: violet.withValues(alpha: 0.10),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: CustomPaint(painter: DessinPendu(erreurs)),
            ),

            const SizedBox(height: 25),
            const Text(
              'TROUVE LE MOT MYSTÈRE',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: violet,
              ),
            ),
            const SizedBox(height: 18),

            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 12,
              children: mot.split('').map((lettre) {
                bool visible = lettresChoisies.contains(lettre);

                return Container(
                  width: 34,
                  height: 43,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: visible ? lavande : const Color(0xFFFFE8F1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border(
                      bottom: BorderSide(
                        color: visible ? violet : rose,
                        width: 3,
                      ),
                    ),
                  ),
                  child: Text(
                    visible ? lettre : '',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: violet,
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 22),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: indiceUtilise ? null : utiliserIndice,
                icon: const Icon(Icons.lightbulb),
                label: Text(
                  indiceUtilise
                      ? 'INDICE DÉJÀ UTILISÉ'
                      : 'UTILISER UN INDICE (-20 POINTS)',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: jaune,
                  foregroundColor: texte,
                  disabledBackgroundColor: Colors.grey.shade300,
                  padding: const EdgeInsets.all(14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 22),
            const Text(
              'CHOISIS UNE LETTRE',
              style: TextStyle(
                color: violet,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 15),

            Wrap(
              alignment: WrapAlignment.center,
              spacing: 7,
              runSpacing: 9,
              children: lettres.map((lettre) {
                bool utilisee = lettresChoisies.contains(lettre);
                bool correcte = mot.contains(lettre);

                return SizedBox(
                  width: 39,
                  height: 43,
                  child: ElevatedButton(
                    onPressed: utilisee ? null : () => choisirLettre(lettre),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: utilisee
                          ? (correcte ? turquoise : rose)
                          : Colors.white,
                      foregroundColor: utilisee ? Colors.white : violet,
                      disabledBackgroundColor: correcte ? turquoise : rose,
                      disabledForegroundColor: Colors.white,
                      elevation: utilisee ? 0 : 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: utilisee
                              ? Colors.transparent
                              : violet.withValues(alpha: 0.3),
                        ),
                      ),
                    ),
                    child: Text(
                      lettre,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            const Text(
              'Bonne chance ! 🍀',
              style: TextStyle(
                color: texte,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// INFORMATIONS DU JEU
Widget infoJeu(String titre, String valeur, Color couleur) {
  return Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 5),
      decoration: BoxDecoration(
        color: couleur.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(
            titre,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: couleur,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            valeur,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: texte,
            ),
          ),
        ],
      ),
    ),
  );
}

// NOUVEAU DESSIN DU PENDU
class DessinPendu extends CustomPainter {
  final int erreurs;

  DessinPendu(this.erreurs);

  @override
  void paint(Canvas canvas, Size size) {
    double x = size.width / 2;

    final violet = Paint()
      ..color = const Color(0xFF9B5DE5)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final rose = Paint()
      ..color = const Color(0xFFFF70A6)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final turquoise = Paint()
      ..color = const Color(0xFF55DDE0)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final jaune = Paint()
      ..color = const Color(0xFFFFD166)
      ..style = PaintingStyle.fill;

    // POTENCE
    canvas.drawLine(
      Offset(x - 65, size.height - 12),
      Offset(x + 65, size.height - 12),
      violet,
    );

    canvas.drawLine(Offset(x, size.height - 12), Offset(x, 12), violet);

    canvas.drawLine(Offset(x, 12), Offset(x + 65, 12), violet);

    // CORDE
    canvas.drawLine(Offset(x + 65, 12), Offset(x + 65, 38), rose);

    // TETE
    if (erreurs >= 1) {
      final tete = Paint()
        ..color = const Color(0xFFFFDCE9)
        ..style = PaintingStyle.fill;

      final contour = Paint()
        ..color = const Color(0xFFFF70A6)
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke;

      canvas.drawCircle(Offset(x + 65, 55), 17, tete);
      canvas.drawCircle(Offset(x + 65, 55), 17, contour);

      // YEUX
      final yeux = Paint()
        ..color = const Color(0xFF44345C)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(Offset(x + 59, 51), 2, yeux);
      canvas.drawCircle(Offset(x + 71, 51), 2, yeux);

      // SOURIRE
      final sourire = Paint()
        ..color = const Color(0xFFFF70A6)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke;

      canvas.drawArc(
        Rect.fromCircle(center: Offset(x + 65, 56), radius: 6),
        0.2,
        2.7,
        false,
        sourire,
      );
    }

    // CORPS
    if (erreurs >= 2) {
      canvas.drawLine(Offset(x + 65, 72), Offset(x + 65, 120), turquoise);
    }

    // BRAS GAUCHE
    if (erreurs >= 3) {
      canvas.drawLine(Offset(x + 65, 85), Offset(x + 35, 105), rose);
    }

    // BRAS DROIT
    if (erreurs >= 4) {
      canvas.drawLine(Offset(x + 65, 85), Offset(x + 95, 105), rose);
    }

    // JAMBE GAUCHE
    if (erreurs >= 5) {
      canvas.drawLine(Offset(x + 65, 120), Offset(x + 38, 155), violet);
    }

    // JAMBE DROITE
    if (erreurs >= 6) {
      canvas.drawLine(Offset(x + 65, 120), Offset(x + 92, 155), violet);
    }

    // PETITE ETOILE
    canvas.drawCircle(Offset(x - 38, 35), 5, jaune);
  }

  @override
  bool shouldRepaint(covariant DessinPendu ancien) {
    return ancien.erreurs != erreurs;
  }
}

// PAGE DES RESULTATS
class Resultat extends StatelessWidget {
  final bool gagne;
  final String mot;
  final int score;
  final String niveau;

  const Resultat({
    super.key,
    required this.gagne,
    required this.mot,
    required this.score,
    required this.niveau,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFE8F1), Color(0xFFEDE2FF), Color(0xFFE0FAFA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    gagne ? '🏆' : '😢',
                    style: const TextStyle(fontSize: 90),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    gagne ? 'BRAVO !' : 'DOMMAGE !',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: gagne ? violet : rose,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    gagne
                        ? 'Tu as trouvé le mot mystère !'
                        : 'Tu as utilisé tes 6 erreurs.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 17, color: texte),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: violet.withValues(alpha: 0.15),
                          blurRadius: 15,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'LE MOT ÉTAIT',
                          style: TextStyle(
                            color: rose,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          mot,
                          style: const TextStyle(
                            fontSize: 29,
                            color: violet,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 3,
                          ),
                        ),
                        const Divider(height: 35),
                        Text(
                          'Niveau : $niveau',
                          style: const TextStyle(color: texte, fontSize: 16),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Score : $score points',
                          style: const TextStyle(
                            color: violet,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  bouton(
                    texteBouton: 'REJOUER',
                    couleur: violet,
                    icone: Icons.refresh,
                    action: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Jeu(niveau: niveau),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 15),
                  bouton(
                    texteBouton: 'MENU PRINCIPAL',
                    couleur: rose,
                    icone: Icons.home,
                    action: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Accueil(),
                        ),
                        (route) => false,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
