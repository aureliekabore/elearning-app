import 'package:flutter/material.dart';
import 'dart:ui';

class AIAssistantScreen extends StatefulWidget {
  const AIAssistantScreen({super.key});

  @override
  State<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends State<AIAssistantScreen> with TickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, dynamic>> _messages = [];
  bool _isTyping = false;
  
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
    
    _fadeController.forward();
    _slideController.forward();
    
    _addInitialMessages();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _addInitialMessages() {
    setState(() {
      _messages.addAll([
        {
          'id': 1,
          'type': 'bot',
          'content': '🤖 Bonjour ! Je suis votre assistant IA éducatif avancé.',
          'timestamp': DateTime.now(),
        },
        {
          'id': 2,
          'type': 'bot',
          'content': '📚 Je peux vous aider avec les cours, la programmation et les devoirs.',
          'timestamp': DateTime.now(),
        },
        {
          'id': 3,
          'type': 'bot',
          'content': '💡 Posez-moi vos questions et je vous répondrai instantanément !',
          'timestamp': DateTime.now(),
        },
      ]);
    });
  }

  void _sendMessage() {
    final message = _messageController.text.trim();
    if (message.isEmpty) return;

    setState(() {
      _messages.add({
        'id': _messages.length + 1,
        'type': 'user',
        'content': message,
        'timestamp': DateTime.now(),
      });
      _isTyping = true;
    });

    _messageController.clear();
    _scrollToBottom();

    // Simulate AI response
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        _generateAIResponse(message);
      }
    });
  }

  void _generateAIResponse(String userMessage) {
    String response = _getAIResponse(userMessage);
    
    setState(() {
      _messages.add({
        'id': _messages.length + 1,
        'type': 'bot',
        'content': response,
        'timestamp': DateTime.now(),
      });
      _isTyping = false;
    });

    _scrollToBottom();
  }

  String _getAIResponse(String message) {
    final lowerMessage = message.toLowerCase().trim();
    
    // DEBUG: Afficher ce qui est reçu
    print('DEBUG: Message reçu: "$message"');
    print('DEBUG: Message en minuscules: "$lowerMessage"');
    
    // Flutter spécifique
    if (lowerMessage.contains('flutter')) {
      print('DEBUG: Flutter détecté!');
      if (lowerMessage.contains('comment') || lowerMessage.contains('comment faire') || lowerMessage.contains('installer')) {
        print('DEBUG: Installation Flutter demandée!');
        return '''📱 **Installer Flutter - Guide Complet**

Voici comment installer Flutter étape par étape :

**🔧 Étape 1 : Téléchargement**
1. Allez sur [flutter.dev](https://flutter.dev/docs/get-started/install)
2. Téléchargez Flutter SDK pour votre système
3. Décompressez dans un dossier (ex: C:\flutter)

**🔧 Étape 2 : Configuration PATH**
```bash
# Ajoutez Flutter au PATH
export PATH="\$PATH:/c/flutter/bin"
# Sur Windows, ajoutez via Variables d'environnement
```

**🔧 Étape 3 : Vérification**
```bash
flutter doctor
```

**🔧 Étape 4 : Configuration IDE**
- **VS Code** : Extension Flutter
- **Android Studio** : Plugin Flutter
- **Chrome** : Pour développement web

**🚀 Premier projet :**
```bash
flutter create mon_app
cd mon_app
flutter run
```

Besoin d'aide pour une étape spécifique ?''';
      }
      
      if (lowerMessage.contains('widget') || lowerMessage.contains('composant')) {
        print('DEBUG: Widgets Flutter demandés!');
        return '''🎨 **Widgets Flutter - Guide Complet**

Les widgets sont les éléments de base de Flutter :

**📦 Types de Widgets :**

**1. StatelessWidget**
```dart
class MonWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text('Widget immuable'),
    );
  }
}
```

**2. StatefulWidget**
```dart
class MonWidgetState extends StatefulWidget {
  @override
  _MonWidgetState createState() => _MonWidgetState();
}

class _MonWidgetState extends State<MonWidget> {
  int counter = 0;
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Compteur: \$counter'),
        ElevatedButton(
          onPressed: () => setState(() => counter++),
          child: Text('Incrémenter'),
        ),
      ],
    );
  }
}
```

**🎯 Widgets Essentiels :**
- **Container** : Mise en page et style
- **Row/Column** : Layout horizontal/vertical
- **Stack** : Superposition
- **ListView** : Listes défilantes
- **GridView** : Grilles

Quel type de widget voulez-vous créer ?''';
      }
      
      // Réponse par défaut pour Flutter
      print('DEBUG: Réponse par défaut Flutter!');
      return '''📱 **Flutter - Guide Complet**

Flutter est le framework UI de Google pour créer des applications natives multiplateformes avec un seul codebase.

**🔧 Installation et Configuration :**
```bash
# 1. Installer Flutter SDK
curl -O https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.19.0-stable.zip
# 2. Ajouter au PATH
export PATH="\$PATH:/path/to/flutter/bin"
# 3. Vérifier l'installation
flutter doctor
```

**📦 Structure de Projet :**
```
mon_app/
├── lib/
│   ├── main.dart
│   ├── screens/
│   ├── widgets/
│   └── models/
├── assets/
└── pubspec.yaml
```

**🎯 Widgets Essentiels :**
- **StatelessWidget** : Widgets immuables
- **StatefulWidget** : Widgets avec état
- **Container** : Mise en page et style
- **Row/Column** : Layout horizontal/vertical
- **Stack** : Superposition d'éléments

**💡 Bonnes Pratiques :**
1. **Séparer la logique** de l'UI
2. **Utiliser const** pour les widgets immuables
3. **Gérer l'état** avec Provider/Bloc
4. **Optimiser les rebuilds** avec keys

**🚀 Exemple Complet :**
```dart
class MonApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Mon App')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => print('Hello Flutter!'),
            child: Text('Cliquez-moi'),
          ),
        ),
      ),
    );
  }
}
```

**📚 Ressources Recommandées :**
- [Documentation Flutter](https://flutter.dev/docs)
- [Flutter YouTube](https://youtube.com/flutter)
- [Community](https://github.com/flutter/flutter)

Sur quel aspect de Flutter voulez-vous vous concentrer ?''';
    }
    
    // React spécifique
    if (lowerMessage.contains('react')) {
      print('DEBUG: React détecté!');
      if (lowerMessage.contains('hook') || lowerMessage.contains('usestate')) {
        print('DEBUG: useState React demandé!');
        return '''⚛️ **React Hooks - useState Expliqué**

useState est le hook le plus important dans React :

**📋 Syntaxe de base :**
```jsx
import { useState } from 'react';

function Compteur() {
  const [count, setCount] = useState(0);
  
  return (
    <div>
      <p>Compteur: {count}</p>
      <button onClick={() => setCount(count + 1)}>
        +1
      </button>
    </div>
  );
}
```

**🎯 Points clés :**
- **count** : valeur actuelle
- **setCount** : fonction pour modifier
- **0** : valeur initiale

**💡 Exemples pratiques :**

**String :**
```jsx
const [name, setName] = useState('');
```

**Booléen :**
```jsx
const [isVisible, setIsVisible] = useState(false);
```

**Objet :**
```jsx
const [user, setUser] = useState({ name: '', age: 0 });
```

**Tableau :**
```jsx
const [items, setItems] = useState([]);
```

**🔧 Règles importantes :**
1. **Appeler setCount** crée un re-render
2. **Ne pas modifier** l'état directement
3. **Utiliser la fonction précédente** pour les mises à jour

```jsx
// ✅ Correct
setCount(prevCount => prevCount + 1);

// ❌ Incorrect
count = count + 1;
```

Sur quel aspect de useState voulez-vous plus de détails ?''';
      }
      
      if (lowerMessage.contains('composant') || lowerMessage.contains('component')) {
        print('DEBUG: Composants React demandés!');
        return '''⚛️ **Composants React - Guide Complet**

Les composants sont les briques de base de React :

**📦 Types de composants :**

**1. Composant fonctionnel**
```jsx
function Welcome({ name, age }) {
  return (
    <div>
      <h1>Bonjour {name}!</h1>
      <p>Âge: {age}</p>
    </div>
  );
}
```

**2. Composant avec hooks**
```jsx
import { useState, useEffect } from 'react';

function Profile({ userId }) {
  const [user, setUser] = useState(null);
  
  useEffect(() => {
    fetchUser(userId).then(setUser);
  }, [userId]);
  
  if (!user) return <div>Chargement...</div>;
  
  return <div>{user.name}</div>;
}
```

**🎯 Props :**
```jsx
// Props avec déstructuration
function Card({ title, content, color }) {
  return (
    <div style={{ backgroundColor: color }}>
      <h2>{title}</h2>
      <p>{content}</p>
    </div>
  );
}
```

**💡 Bonnes pratiques :**
- **Noms des composants** en PascalCase
- **Props immuables**
- **Components petits** et réutilisables

Quel type de composant voulez-vous créer ?''';
      }
      
      // Réponse par défaut pour React
      print('DEBUG: Réponse par défaut React!');
      return '''⚛️ **React - Guide Complet**

React est la bibliothèque JavaScript de Facebook pour créer des interfaces utilisateur modernes.

**🔧 Installation :**
```bash
# Créer un nouveau projet
npx create-react-app mon-app
cd mon-app
npm start
```

**📦 Concepts Fondamentaux :**

**1. Components :**
```jsx
function Welcome({ name }) {
  return <h1>Bonjour {name}!</h1>;
}
```

**2. State et Hooks :**
```jsx
import { useState, useEffect } from 'react';

function Counter() {
  const [count, setCount] = useState(0);
  
  useEffect(() => {
    document.title = \`Compteur: \${count}\`;
  }, [count]);
  
  return (
    <div>
      <p>Compteur: {count}</p>
      <button onClick={() => setCount(count + 1)}>
        Incrémenter
      </button>
    </div>
  );
}
```

**🎯 Best Practices :**
- **Components petits** et réutilisables
- **Props immuables**
- **State local** pour l'UI

Quelle fonctionnalité de React voulez-vous approfondir ?''';
    }
    
    // Apprendre programmation
    if (lowerMessage.contains('apprendre') && lowerMessage.contains('programmation')) {
      print('DEBUG: Apprendre programmation détecté!');
      return '''🎓 **Apprendre la Programmation - Feuille de Route**

Voici le meilleur chemin pour apprendre la programmation :

**📅 Mois 1-2 : Les Fondamentaux**
- **HTML/CSS** : Structure et style web (2 semaines)
- **JavaScript** : Logique de programmation (2 semaines)
- **Algorithmes** : Base de la logique (2 semaines)

**📅 Mois 3-4 : Langage Principal**
- Choisissez **UN** langage :
  - **Python** : Data Science, IA, Backend
  - **JavaScript** : Web, Frontend
  - **Java** : Entreprise, Android
  - **C#** : Gaming, .NET

**📅 Mois 5-6 : Framework et Projets**
- **React/Vue** si JavaScript
- **Django/Flask** si Python
- **Spring** si Java
- **Projets personnels** obligatoires

**📅 Mois 7-8 : Spécialisation**
- **Base de données** : SQL et NoSQL
- **Git/GitHub** : Version control
- **Déploiement** : Mettre en ligne

**🎯 Méthode efficace :**
1. **Théorie** : 30% du temps
2. **Pratique** : 70% du temps
3. **Projets** : 1 par semaine minimum

Sur quel langage voulez-vous vous concentrer ?''';
    }
    
    // Aide générale
    if (lowerMessage.contains('aide') || lowerMessage.contains('problème') || lowerMessage.contains('bug')) {
      print('DEBUG: Aide demandée!');
      return '''🆘 **Aide Technique - Diagnostic**

Je peux vous aider avec votre problème ! Pour mieux vous aider :

**🔍 Informations nécessaires :**
1. **Langage/Framework** utilisé
2. **Message d'erreur** complet
3. **Code concerné** (extrait)
4. **Ce que vous essayez** de faire
5. **Ce qui se passe** réellement

**🛠️ Types de problèmes que je peux résoudre :**
- **Syntaxe** et erreurs de frappe
- **Logique** et algorithmes
- **Architecture** et design patterns
- **Performance** et optimisation

Quel est votre problème technique actuel ?''';
    }
    
    // Réponses plus spécifiques selon les mots-clés
    if (lowerMessage.contains('bonjour') || lowerMessage.contains('salut') || lowerMessage.contains('hello')) {
      print('DEBUG: Salutation détectée!');
      return '''👋 **Bonjour ! Bienvenue dans votre Assistant IA**

Je suis là pour vous aider avec votre apprentissage et développement technique !

**🎯 Ce que je peux faire pour vous :**

**💻 Programmation**
- Flutter, React, JavaScript, Python
- Debugging et optimisation

**📚 Éducation**
- Plans d'apprentissage personnalisés
- Explications de concepts complexes

**🚀 Projets**
- Idées et suggestions
- Aide à la planification

**Comment commencer :**
Posez une question spécifique comme : "Comment créer un bouton dans Flutter ?"

Sur quoi souhaitez-vous travailler aujourd'hui ?''';
    }
    
    if (lowerMessage.contains('merci')) {
      print('DEBUG: Remerciement détecté!');
      return '''🙏 **De rien !**

Je suis heureux de vous avoir aidé !

**🌟 Continuez votre apprentissage :**
- **Pratiquez régulièrement**
- **N'hésitez pas** à poser d'autres questions
- **Partagez vos projets** pour obtenir du feedback

**🚀 Prochaine étape ?**
Appliquez ce que vous avez appris et posez-moi votre prochaine question !

Autre question ou besoin d'aide ?''';
    }
    
    // Réponse par défaut plus intelligente
    print('DEBUG: Réponse par défaut!');
    return '''🤖 **Analyse de votre question**

J'ai bien reçu votre message : "${message}"

**🔍 Pour vous aider au mieux, je vais analyser votre besoin :**

**💡 Questions fréquentes que je peux traiter :**

**📱 Flutter/Dart :**
- "Comment créer une interface dans Flutter ?"
- "Qu'est-ce qu'un StatefulWidget ?"
- "Comment gérer l'état dans Flutter ?"

**⚛️ React/JavaScript :**
- "Comment utiliser useState dans React ?"
- "Quelle est la différence entre props et state ?"
- "Comment créer un composant React ?"

**🎓 Apprendre :**
- "Je veux apprendre à programmer"
- "Quel langage choisir pour débuter ?"
- "Comment organiser mon apprentissage ?"

**🎯 Pour une réponse précise, reformulez avec :**
- Le **langage/framework** concerné
- Le **problème spécifique** que vous rencontrez
- Ce que vous **essayez de faire**

**Exemple :** "Dans React, comment créer un formulaire qui valide l'email ?"

**Quelle est votre question technique ou besoin d'apprentissage précis ?**''';
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF6366F1),
              Color(0xFF8B5CF6),
              Color(0xFFF8FAFC),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Column(
                      children: [
                        _buildMessagesList(),
                        _buildTypingIndicator(),
                        _buildInputArea(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.smart_toy,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI Assistant',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Toujours là pour vous aider',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(width: 48), // Balance the back button
        ],
      ),
    );
  }

  Widget _buildMessagesList() {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ListView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.all(20),
          itemCount: _messages.length,
          itemBuilder: (context, index) {
            final message = _messages[index];
            final isUser = message['type'] == 'user';
            
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: Row(
                mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isUser) ...[
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFF6366F1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.smart_toy,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isUser 
                            ? const Color(0xFF6366F1)
                            : const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isUser 
                              ? const Color(0xFF6366F1)
                              : const Color(0xFFE5E7EB),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            message['content'],
                            style: TextStyle(
                              color: isUser ? Colors.white : const Color(0xFF1F2937),
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _formatTime(message['timestamp']),
                            style: TextStyle(
                              color: isUser 
                                  ? Colors.white.withOpacity(0.7)
                                  : const Color(0xFF6B7280),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (isUser) ...[
                    const SizedBox(width: 12),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    if (!_isTyping) return const SizedBox.shrink();
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.smart_toy,
              color: Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Row(
            children: List.generate(3, (index) {
              return AnimatedContainer(
                duration: Duration(milliseconds: 300 + (index * 100)),
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(right: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF6366F1),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _messageController,
              style: const TextStyle(
                color: Color(0xFF1F2937),
                fontSize: 16,
              ),
              decoration: InputDecoration(
                hintText: 'Posez votre question...',
                hintStyle: TextStyle(
                  color: const Color(0xFF6B7280),
                  fontSize: 16,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 16),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: IconButton(
              onPressed: _sendMessage,
              icon: const Icon(
                Icons.send,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 1) {
      return 'À l\'instant';
    } else if (difference.inMinutes < 60) {
      return 'Il y a \${difference.inMinutes} min';
    } else if (difference.inHours < 24) {
      return 'Il y a \${difference.inHours} h';
    } else {
      return '\${timestamp.day}/\${timestamp.month}/\${timestamp.year}';
    }
  }
}
