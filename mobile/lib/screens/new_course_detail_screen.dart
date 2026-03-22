import 'package:flutter/material.dart';
import '../utils/auth_service.dart';

class NewCourseDetailScreen extends StatefulWidget {
  final String courseId;
  
  const NewCourseDetailScreen({
    super.key,
    required this.courseId,
  });

  @override
  State<NewCourseDetailScreen> createState() => _NewCourseDetailScreenState();
}

class _NewCourseDetailScreenState extends State<NewCourseDetailScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  Map<String, dynamic>? _course;
  bool _isLoading = true;
  bool _isEnrolled = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadCourseDetails();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadCourseDetails() async {
    setState(() => _isLoading = true);
    
    // Simuler le chargement des détails du cours
    await Future.delayed(const Duration(seconds: 1));
    
    setState(() {
      _course = {
        'id': widget.courseId,
        'title': 'Introduction à Flutter',
        'instructor': 'John Doe',
        'instructorAvatar': 'JD',
        'image': 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3',
        'price': 29.99,
        'rating': 4.8,
        'students': 245,
        'duration': '12 heures',
        'level': 'Débutant',
        'category': 'Développement',
        'description': 'Apprenez les bases de Flutter pour créer des applications mobiles magnifiques pour iOS et Android. Ce cours complet vous guidera à travers les concepts fondamentaux, la configuration de l\'environnement, et la création de vos premières applications.',
        'whatYouWillLearn': [
          'Configuration de l\'environnement de développement',
          'Widgets et state management',
          'Navigation et routing',
          'Intégration avec des APIs',
          'Déploiement sur iOS et Android',
        ],
        'prerequisites': [
          'Connaissances de base en programmation',
          'Familiarité avec les concepts orientés objet',
        ],
        'syllabus': [
          {
            'module': 'Module 1: Introduction',
            'duration': '1 heure',
            'lessons': [
              {'title': 'Présentation de Flutter', 'duration': '15 min'},
              {'title': 'Installation et configuration', 'duration': '30 min'},
              {'title': 'Première application', 'duration': '15 min'},
            ]
          },
          {
            'module': 'Module 2: Widgets de base',
            'duration': '2 heures',
            'lessons': [
              {'title': 'Stateless vs Stateful', 'duration': '25 min'},
              {'title': 'Layouts et positionnement', 'duration': '35 min'},
              {'title': 'Gestion des entrées utilisateur', 'duration': '30 min'},
              {'title': 'Scrolling et listes', 'duration': '30 min'},
            ]
          },
          {
            'module': 'Module 3: Navigation',
            'duration': '1.5 heures',
            'lessons': [
              {'title': 'Navigator et routes', 'duration': '30 min'},
              {'title': 'Passage de paramètres', 'duration': '20 min'},
              {'title': 'Navigation par tab', 'duration': '25 min'},
              {'title': 'Drawer et menus', 'duration': '15 min'},
            ]
          },
        ],
        'reviews': [
          {
            'student': 'Alice Martin',
            'avatar': 'AM',
            'rating': 5,
            'date': '15/03/2024',
            'comment': 'Excellent cours ! John est un instructeur très pédagogue et les explications sont claires. J\'ai beaucoup appris et je recommande ce cours à tous les débutants.',
          },
          {
            'student': 'Bob Dupont',
            'avatar': 'BD',
            'rating': 4,
            'date': '10/03/2024',
            'comment': 'Très bon contenu, mais j\'aurais aimé plus d\'exemples pratiques. Le rythme est bon et les sujets sont bien couverts.',
          },
          {
            'student': 'Carla Bernard',
            'avatar': 'CB',
            'rating': 5,
            'date': '05/03/2024',
            'comment': 'Parfait pour débuter ! Les explications sont progressives et les projets sont intéressants. J\'ai pu créer ma première application Flutter après ce cours.',
          },
        ],
      };
      _isEnrolled = false; // Simuler l'état d'inscription
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_course == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Erreur')),
        body: const Center(
          child: Text('Impossible de charger les détails du cours'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 250,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Image.network(
                  _course!['image'],
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.book, color: Colors.grey, size: 50),
                    );
                  },
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.favorite_border),
                  onPressed: () {
                    // TODO: Ajouter aux favoris
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: () {
                    // TODO: Partager le cours
                  },
                ),
              ],
            ),
          ];
        },
        body: Column(
          children: [
            // Informations principales du cours
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _course!['title'],
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF042444),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 16,
                                  backgroundColor: const Color(0xFF00C6FF).withOpacity(0.1),
                                  child: Text(
                                    _course!['instructorAvatar'],
                                    style: const TextStyle(
                                      color: Color(0xFF00C6FF),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _course!['instructor'],
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF042444),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.star, size: 14, color: Colors.amber),
                                        Text(
                                          '${_course!['rating']}',
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          '${_course!['students']} étudiants',
                                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${_course!['price']}€',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF00C6FF),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              _course!['level'],
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.green,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.schedule, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        _course!['duration'],
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.category, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        _course!['category'],
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Onglets
            TabBar(
              controller: _tabController,
              labelColor: Colors.grey[600],
              labelStyle: const TextStyle(fontWeight: FontWeight.w500),
              indicatorColor: const Color(0xFF00C6FF),
              tabs: const [
                Tab(text: 'Aperçu'),
                Tab(text: 'Syllabus'),
                Tab(text: 'Avis'),
              ],
            ),
            
            // Contenu des onglets
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildOverviewTab(),
                  _buildSyllabusTab(),
                  _buildReviewsTab(),
                ],
              ),
            ),
          ],
        ),
        
        // Footer fixe
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            child: ElevatedButton(
              onPressed: _isEnrolled ? _continueCourse : _enrollCourse,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C6FF),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _isEnrolled ? 'Continuer le cours' : 'S\'inscrire',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (_isEnrolled) ...[
                    const SizedBox(width: 8),
                    const Icon(Icons.play_arrow),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _course!['description'],
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Color(0xFF042444),
            ),
          ),
          const SizedBox(height: 24),
          
          // Ce que vous allez apprendre
          const Text(
            'Ce que vous allez apprendre',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF042444),
            ),
          ),
          const SizedBox(height: 12),
          ...(_course!['whatYouWillLearn'] as List).map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: const Color(0xFF00C6FF), size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          
          const SizedBox(height: 24),
          
          // Prérequis
          const Text(
            'Prérequis',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF042444),
            ),
          ),
          const SizedBox(height: 12),
          ...(_course!['prerequisites'] as List).map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(Icons.arrow_right, color: Colors.grey[600], size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildSyllabusTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _course!['syllabus'].length,
      itemBuilder: (context, index) {
        final module = _course!['syllabus'][index];
        return ExpansionTile(
          title: Row(
            children: [
              Icon(Icons.folder, color: const Color(0xFF00C6FF)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  module['module'],
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              Text(
                module['duration'],
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          children: (module['lessons'] as List).map<Widget>((lesson) {
            return ListTile(
              leading: const Icon(Icons.play_circle_outline),
              title: Text(lesson['title']),
              trailing: Text(lesson['duration']),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildReviewsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _course!['reviews'].length,
      itemBuilder: (context, index) {
        final review = _course!['reviews'][index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: const Color(0xFF00C6FF).withOpacity(0.1),
                    child: Text(
                      review['avatar'],
                      style: const TextStyle(
                        color: Color(0xFF00C6FF),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          review['student'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF042444),
                          ),
                        ),
                        Row(
                          children: [
                            ...List.generate(5, (index) {
                              return Icon(
                                index < review['rating'] ? Icons.star : Icons.star_border,
                                size: 16,
                                color: Colors.amber,
                              );
                            }),
                            const SizedBox(width: 8),
                            Text(
                              review['date'],
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                review['comment'],
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: Color(0xFF042444),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _enrollCourse() {
    // TODO: Implémenter l'inscription au cours
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Inscription au cours en cours...'),
        backgroundColor: Color(0xFF00C6FF),
      ),
    );
  }

  void _continueCourse() {
    // TODO: Naviguer vers le lecteur de cours
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Redirection vers le cours...'),
        backgroundColor: Color(0xFF00C6FF),
      ),
    );
  }
}
