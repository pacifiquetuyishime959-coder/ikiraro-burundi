import 'package:flutter/material.dart';
import 'data/ikiraro_data.dart';

void main() {
  runApp(const IkiraroApp());
}

class IkiraroApp extends StatefulWidget {
  const IkiraroApp({super.key});

  @override
  State<IkiraroApp> createState() => _IkiraroAppState();
}

class _IkiraroAppState extends State<IkiraroApp> {
  bool _isKirundi = false;
  bool _entered = false;
  String _role = 'Jeune / Adulte';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IKIRARO BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD84315),
          primary: const Color(0xFFD84315),
          secondary: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFBF6F3),
      ),
      home: !_entered
          ? IkiraroWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: (role) {
                setState(() {
                  _role = role;
                  _entered = true;
                });
              },
            )
          : IkiraroMainShell(
              isKirundi: _isKirundi,
              role: _role,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onLogout: () => setState(() => _entered = false),
            ),
    );
  }
}

class IkiraroWelcomeScreen extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onEnter;

  const IkiraroWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  State<IkiraroWelcomeScreen> createState() => _IkiraroWelcomeScreenState();
}

class _IkiraroWelcomeScreenState extends State<IkiraroWelcomeScreen> {
  String _selectedRole = 'Jeune / Adulte';

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final roles = [
      {'id': 'Adolescent / Jeune', 'fr': '🌱 Adolescent / Jeune', 'rn': '🌱 Umuyabaga / Urwaruka'},
      {'id': 'Personne âgée', 'fr': '🌟 Personne âgée (Aîné)', 'rn': '🌟 Umuntu akuze'},
      {'id': 'Facilitateur communautaire', 'fr': '🤝 Facilitateur communautaire', 'rn': '🤝 Umufasha w’ibiyago'},
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFBF360C), Color(0xFFE64A19)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.handshake, color: Colors.white, size: 36),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'IKIRARO BURUNDI',
                          style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Ibisekuru bibiri, ubumenyi bubiri, kazoza kamwe. »'
                        : '« Deux générations, deux expériences, un avenir commun. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Ikiraro gihuza urwaruka n’abakuze mu mahoro no gufashanya.'
                        : 'Le pont entre les jeunes et les personnes âgées pour dialoguer et apprendre ensemble.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              rn ? '1. Hitamwo ururimi' : '1. Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '2. Uri nde ?' : '2. Qui êtes-vous ?',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            ...roles.map((r) {
              final selected = _selectedRole == r['id'];
              return Card(
                color: selected ? const Color(0xFFFBE9E7) : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: selected ? const BorderSide(color: Color(0xFFD84315), width: 1.5) : BorderSide.none,
                ),
                child: ListTile(
                  title: Text(rn ? r['rn']! : r['fr']!, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                  trailing: selected ? const Icon(Icons.check_circle, color: Color(0xFFD84315)) : null,
                  onTap: () => setState(() => _selectedRole = r['id']!),
                ),
              );
            }),
            const SizedBox(height: 22),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD84315),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Tangura' : 'Commencer',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () => widget.onEnter(_selectedRole),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IkiraroMainShell extends StatefulWidget {
  final bool isKirundi;
  final String role;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onLogout;

  const IkiraroMainShell({
    super.key,
    required this.isKirundi,
    required this.role,
    required this.onLanguageChanged,
    required this.onLogout,
  });

  @override
  State<IkiraroMainShell> createState() => _IkiraroMainShellState();
}

class _IkiraroMainShellState extends State<IkiraroMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      DialogueTabScreen(isKirundi: rn),
      ExchangeTabScreen(isKirundi: rn),
      StoriesTabScreen(isKirundi: rn),
      EventsTabScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD84315),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('IKIRARO BURUNDI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(widget.role, style: const TextStyle(fontSize: 11, color: Colors.white70)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: widget.onLogout),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFFD84315), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.forum_outlined),
            selectedIcon: const Icon(Icons.forum),
            label: rn ? 'Ikiyago' : 'Dialogue',
          ),
          NavigationDestination(
            icon: const Icon(Icons.swap_horiz_outlined),
            selectedIcon: const Icon(Icons.swap_horiz),
            label: rn ? 'Kwigishanya' : 'Échanges',
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: rn ? 'Imigani' : 'Histoires',
          ),
          NavigationDestination(
            icon: const Icon(Icons.event_outlined),
            selectedIcon: const Icon(Icons.event),
            label: rn ? 'Ibikorwa' : 'Rencontres',
          ),
        ],
      ),
    );
  }
}

class DialogueTabScreen extends StatefulWidget {
  final bool isKirundi;
  const DialogueTabScreen({super.key, required this.isKirundi});

  @override
  State<DialogueTabScreen> createState() => _DialogueTabScreenState();
}

class _DialogueTabScreenState extends State<DialogueTabScreen> {
  final Set<String> _liked = {};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: intergenTopicsList.length,
      itemBuilder: (context, i) {
        final t = intergenTopicsList[i];
        final isLiked = _liked.contains(t.id);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? t.titleRn : t.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFFBF360C))),
                const SizedBox(height: 6),
                Text(rn ? t.questionRn : t.questionFr, style: const TextStyle(fontSize: 14.5, height: 1.35)),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    icon: Icon(isLiked ? Icons.favorite : Icons.favorite_border, color: const Color(0xFFD84315)),
                    label: Text(
                      isLiked
                          ? (rn ? 'Naravyize ✓' : 'J’ai appris ✓')
                          : (rn ? 'Naravyize (${t.reactions})' : 'J’ai appris (${t.reactions})'),
                    ),
                    onPressed: () {
                      setState(() {
                        if (isLiked) {
                          _liked.remove(t.id);
                        } else {
                          _liked.add(t.id);
                        }
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ExchangeTabScreen extends StatelessWidget {
  final bool isKirundi;
  const ExchangeTabScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: knowledgeExchangesList.length,
      itemBuilder: (context, i) {
        final k = knowledgeExchangesList[i];
        final elderToYouth = k.direction == 'ELDER_TO_YOUTH';
        return Card(
          color: elderToYouth ? const Color(0xFFFFF8E1) : const Color(0xFFE3F2FD),
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  elderToYouth
                      ? (rn ? '🌟 Abakuze → Urwaruka' : '🌟 Les aînés enseignent aux jeunes')
                      : (rn ? '📱 Urwaruka → Abakuze' : '📱 Les jeunes enseignent aux aînés'),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: elderToYouth ? const Color(0xFFE65100) : const Color(0xFF1565C0),
                  ),
                ),
                const SizedBox(height: 6),
                Text(rn ? k.titleRn : k.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
                const SizedBox(height: 6),
                Text(rn ? k.descriptionRn : k.descriptionFr, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class StoriesTabScreen extends StatefulWidget {
  final bool isKirundi;
  const StoriesTabScreen({super.key, required this.isKirundi});

  @override
  State<StoriesTabScreen> createState() => _StoriesTabScreenState();
}

class _StoriesTabScreenState extends State<StoriesTabScreen> {
  final List<ElderStory> _stories = List.from(elderStoriesList);
  final _titleCtrl = TextEditingController();
  final _contentCtrl = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ..._stories.map((s) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(rn ? s.categoryRn : s.categoryFr, style: const TextStyle(fontSize: 11.5, color: Color(0xFFD84315), fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(rn ? s.titleRn : s.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 6),
                    Text(rn ? s.contentRn : s.contentFr, style: const TextStyle(fontSize: 14, height: 1.4)),
                    const SizedBox(height: 6),
                    Text('— ${s.authorLabel}', style: const TextStyle(fontSize: 12, color: Colors.black54, fontStyle: FontStyle.italic)),
                  ],
                ),
              ),
            )),
        const SizedBox(height: 12),
        Text(
          rn ? 'Ongerako umugani canke inkuru (n’uruhusha)' : 'Ajouter un proverbe ou souvenir (avec consentement)',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _titleCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Umutwe' : 'Titre ou proverbe',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _contentCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            labelText: rn ? 'Insiguro canke inkuru' : 'Explication ou histoire',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD84315), foregroundColor: Colors.white),
          icon: const Icon(Icons.add),
          label: Text(rn ? 'Bika inkuru' : 'Enregistrer le témoignage'),
          onPressed: () {
            if (_titleCtrl.text.trim().isEmpty || _contentCtrl.text.trim().isEmpty) return;
            setState(() {
              _stories.insert(
                0,
                ElderStory(
                  id: 'H${_stories.length + 1}',
                  categoryFr: 'Partage communautaire',
                  categoryRn: 'Inkuru nshasha',
                  titleFr: _titleCtrl.text.trim(),
                  titleRn: _titleCtrl.text.trim(),
                  contentFr: _contentCtrl.text.trim(),
                  contentRn: _contentCtrl.text.trim(),
                  authorLabel: 'Avec consentement',
                ),
              );
              _titleCtrl.clear();
              _contentCtrl.clear();
            });
          },
        ),
      ],
    );
  }
}

class EventsTabScreen extends StatefulWidget {
  final bool isKirundi;
  const EventsTabScreen({super.key, required this.isKirundi});

  @override
  State<EventsTabScreen> createState() => _EventsTabScreenState();
}

class _EventsTabScreenState extends State<EventsTabScreen> {
  final Set<String> _joined = {};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(10)),
          child: Text(
            rn
                ? 'ℹ️ Abakuze batagira terefone bashobora kwitabira bafashijwe n’umufasha.'
                : 'ℹ️ Les personnes âgées sans smartphone peuvent participer avec l’aide d’un facilitateur communautaire.',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF0D47A1)),
          ),
        ),
        const SizedBox(height: 12),
        ...intergenEventsList.map((e) {
          final isJoined = _joined.contains(e.id);
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(rn ? e.titleRn : e.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
                  const SizedBox(height: 4),
                  Text('📍 ${e.location} · 📅 ${e.date}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                  Text(e.org, style: const TextStyle(fontSize: 12, color: Color(0xFFD84315), fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text(rn ? e.descriptionRn : e.descriptionFr, style: const TextStyle(fontSize: 13.5)),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isJoined ? Colors.grey : const Color(0xFFD84315),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          if (isJoined) {
                            _joined.remove(e.id);
                          } else {
                            _joined.add(e.id);
                          }
                        });
                      },
                      child: Text(isJoined ? (rn ? 'Wiyandikishije ✓' : 'Inscrit ✓') : (rn ? 'Kwitabira' : 'S’inscrire')),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
