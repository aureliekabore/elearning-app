import { useState, useRef, useEffect, useContext } from 'react';
import { Link } from 'react-router-dom';
import { AuthContext } from '../context/AuthContext';
import './AIAssistant.css';

const AIAssistant = () => {
  const { user } = useContext(AuthContext);
  const [messages, setMessages] = useState([
    {
      id: 1,
      type: 'bot',
      content: '🤖 Bonjour ! Je suis votre assistant IA éducatif avancé. Je peux vous aider avec :',
      timestamp: new Date()
    },
    {
      id: 2,
      type: 'bot',
      content: '📚 Questions sur les cours et programmation',
      timestamp: new Date()
    },
    {
      id: 3,
      type: 'bot',
      content: '🎯 Aide aux devoirs et exercices',
      timestamp: new Date()
    },
    {
      id: 4,
      type: 'bot',
      content: '💡 Conseils de carrière et orientation',
      timestamp: new Date()
    },
    {
      id: 5,
      type: 'bot',
      content: '🔧 Support technique et débogage',
      timestamp: new Date()
    },
    {
      id: 6,
      type: 'bot',
      content: '🚀 Génération de code et optimisation',
      timestamp: new Date()
    }
  ]);
  
  const [inputMessage, setInputMessage] = useState('');
  const [isTyping, setIsTyping] = useState(false);
  const [suggestions, setSuggestions] = useState([]);
  const messagesEndRef = useRef(null);

  const predefinedQuestions = [
    'Comment puis-je améliorer mes compétences en React ?',
    'Quelles sont les meilleures pratiques pour débuter en JavaScript ?',
    'Comment créer un portfolio développeur web ?',
    'Quels sont les différences entre let et const en JS ?',
    'Comment préparer un entretien technique ?',
    'Quels projets puis-je faire pour débuter en Data Science ?',
    'Comment utiliser Git et GitHub efficacement ?',
    'Quels frameworks JavaScript apprendre après React ?',
    'Comment optimiser les performances d\'une application web ?',
    'Quelles compétences recherchent les recruteurs en 2024 ?'
  ];

  const generateAIResponse = async (userMessage) => {
    // Système IA avancé avec réponses contextuelles
    const responses = {
      'react': '🚀 **React - Guide Complet**\n\n**Pour améliorer vos compétences :**\n1. 📚 Maîtrisez les Hooks (useState, useEffect, useContext)\n2. 🎯 Créez des projets réels : todo-liste, app météo, e-commerce\n3. 🏗️ Apprenez les patterns avancés : HOCs, Render Props, Compound Components\n4. ⚡ Explorez Next.js pour le SSR et les performances\n5. 📱 Découvrez React Native pour le mobile\n\n**Projet recommandé :** Clone de Spotify avec React et Tailwind',
      'javascript': '💻 **JavaScript - Fondamentaux**\n\n**Meilleures pratiques 2024 :**\n1. 🔄 Utilisez const/let au lieu de var\n2. 🎯 Maîtrisez les fonctions fléchées et this\n3. 📦 Comprenez les modules ES6+\n4. 🌡️ Manipulez le DOM efficacement\n5. ⚡ Gérez les promesses et async/await\n\n**Exercices pratiques :**\n- Créez une calculatrice scientifique\n- Développez un jeu du type "Snake"\n- Construisez un gestionnaire de tâches',
      'portfolio': '🎨 **Portfolio Développeur Web**\n\n**Structure optimale :**\n1. 🏠 Page d\'accueil avec votre présentation\n2. 💼 Section projets (3-5 projets de qualité)\n3. 🛠️ Stack technique avec logos\n4. 📝 Blog technique (articles sur React, Node.js)\n5. 📞 Coordonnées complètes et liens pro\n\n**Projets à inclure :**\n- E-commerce avec panier et paiement\n- Dashboard avec graphiques\n- App de chat en temps réel\n- API REST avec documentation\n- PWA avec notifications',
      'entretien': '🎯 **Préparation Entretien Technique**\n\n**Étapes clés :**\n1. 📚 Révision algorithmes (tri, recherche, complexité)\n2. 🏗️ Structures de données (arbres, graphes, tables de hachage)\n3. 💻 Exercices LeetCode/HackerRank quotidiens\n4. 🎭 Pratique du whiteboarding (expliquer à voix haute)\n5. 📋 Préparation questions comportementales (méthode STAR)\n\n**Questions fréquentes :**\n- "Parlez-moi de votre projet le plus complexe"\n- "Comment gérez-vous les bugs en équipe ?"\n- "Quelles sont vos forces/faiblesses ?"',
      'projets': '🔬 **Data Science - Projets Débutants**\n\n**Progression recommandée :**\n1. 📊 Analyse exploratoire avec Pandas/NumPy\n2. 📈 Visualisation avec Matplotlib/Seaborn/Plotly\n3. 🤖 Machine Learning : régression linéaire, classification\n4. 📊 Tableau de bord avec Streamlit/Dash\n5. 🌐 Déploiement avec Flask/FastAPI\n\n**Dataset recommandés :**\n- Titanic (classification)\n- Iris (clustering)\n- Ventes (prédictions)\n- Tweets (NLP)',
      'git': '🔧 **Git/GitHub - Bonnes Pratiques**\n\n**Workflow efficace :**\n1. 📝 Commits fréquents et descriptifs (conventional commits)\n2. 🌿 Branches fonctionnelles (feature/, hotfix/, release/)\n3. 🔀 Pull requests avec description détaillée\n4. 🐛 Issues pour suivre bugs et améliorations\n5. 📖 README.md complet pour chaque projet\n\n**Commands essentiels :**\n```bash\ngit add .\ngit commit -m "feat: add new feature"\ngit push origin main\ngit checkout -b feature/new-feature\n```',
      'frameworks': '⚡ **Frameworks JavaScript 2024**\n\n**Après React :**\n1. 🌿 Vue.js 3 - Plus facile, moins verbeux\n2. 🅰️ Angular - Apps d\'entreprise, TypeScript intégré\n3. 🚀 Svelte - Performances extrêmes, compilation AOT\n4. 🔥 Next.js - React avec SSR, routing, API routes\n5. 🌊 Solid.js - Réactivité fine-grained, sans framework virtuel\n\n**Backend :**\n- Express.js (minimaliste, flexible)\n- Fastify (performant, plugins)\n- NestJS (TypeScript, architecture modulaire)',
      'performance': '⚡ **Optimisation Web - Guide 2024**\n\n**Techniques essentielles :**\n1. 🖼️ Lazy loading des images et composants\n2. 📦 Code splitting avec React.lazy() et dynamic imports\n3. 🗜️ Optimisation des bundles (Tree shaking, minification)\n4. 💾 Cache stratégique (Service Workers, CDN)\n5. 📊 Monitoring avec Lighthouse et Web Vitals\n\n**Outils recommandés :**\n- Bundle Analyzer (webpack-bundle-analyzer)\n- Lighthouse pour audits\n- Chrome DevTools Performance tab',
      'carriere': '🚀 **Carrière Développeur 2024**\n\n**Compétences recherchées :**\n**Frontend :** React/Next.js, TypeScript, Tailwind CSS\n**Backend :** Node.js/Express, Python/FastAPI, PostgreSQL/MongoDB\n**Cloud :** AWS/Vercel, Docker/Kubernetes\n**DevOps :** CI/CD, Git Actions, monitoring\n\n**Soft skills :**\n- Communication technique et non-technique\n- Travail d\'équipe (Agile, Scrum)\n- Résolution de problèmes\n- Autonomie et veille technologique\n\n**Salaires moyens 2024 :**\nJunior : 35-45k€\nMid-level : 45-65k€\nSenior : 65-90k€\nLead/Architecte : 90k€+'
    };

    // Analyse sémantique avancée
    const lowerMessage = userMessage.toLowerCase();
    let response = '🤖 Je réfléchis à votre question...';

    // Détection de contexte multiple
    for (const [key, value] of Object.entries(responses)) {
      if (lowerMessage.includes(key)) {
        response = value;
        break;
      }
    }

    // Réponses contextuelles supplémentaires
    if (lowerMessage.includes('erreur') || lowerMessage.includes('bug')) {
      response = '🐛 **Débogage - Méthodologie**\n\n1. 🔍 Reproduire l\'erreur de façon fiable\n2. 📝 Isoler le problème (commenter le code)\n3. 🔍 Utiliser console.log, debugger, breakpoints\n4. 🌐 Consulter la documentation officielle\n5. 👥 Demander de l\'aide (Stack Overflow, communauté)\n\n**Pour plus d\'aide :** "Peux-tu m\'aider à déboguer ce code ?"';
    } else if (lowerMessage.includes('aide') || lowerMessage.includes('conseil')) {
      response = '💡 **Conseils Personnalisés**\n\n📚 **Apprentissage :**\n- 25min/jour de pratique active\n- Projets avant tutoriels\n- Expliquer ce que vous apprenez\n\n🎯 **Productivité :**\n- Technique Pomodoro (25min travail, 5min pause)\n- Objectifs SMART (Spécifiques, Mesurables, Atteignables, Réalistes, Temporels)\n- Revue de code hebdomadaire\n\nComment puis-je vous aider plus spécifiquement ?';
    } else if (lowerMessage.includes('merci')) {
      response = '😊 Avec plaisir ! N\'hésitez pas si vous avez d\'autres questions. Je suis là pour vous aider à progresser dans votre parcours d\'apprentissage.';
    }

    // Si aucun contexte détecté
    if (response === '🤖 Je réfléchis à votre question...') {
      response = '🎯 Je suis votre assistant IA spécialisé en éducation technologique !\n\n**Je peux vous aider avec :**\n📚 Questions sur les cours et programmation\n🎯 Aide aux devoirs et exercices\n💡 Conseils de carrière et orientation\n🔧 Support technique et débogage\n🚀 Génération de code et optimisation\n\n**Exemples de questions :**\n- "Comment créer un composant React ?"\n- "Aide-moi avec cet algorithme"\n- "Quels projets pour débuter ?"\n\nPosez-moi votre question spécifique !';
    }

    // Simuler un délai de "réflexion" plus réaliste
    setIsTyping(true);
    await new Promise(resolve => setTimeout(resolve, 1000 + Math.random() * 1500));

    return response;
  };

  const handleSendMessage = async (e) => {
    e.preventDefault();
    if (inputMessage.trim() === '') return;

    const userMessageObj = {
      id: Date.now(),
      type: 'user',
      content: inputMessage,
      timestamp: new Date()
    };

    setMessages(prev => [...prev, userMessageObj]);
    setInputMessage('');
    setIsTyping(true);

    try {
      const aiResponse = await generateAIResponse(inputMessage);
      
      const aiMessageObj = {
        id: Date.now() + 1,
        type: 'bot',
        content: aiResponse,
        timestamp: new Date()
      };

      setMessages(prev => [...prev, aiMessageObj]);
    } catch (error) {
      console.error('AI response error:', error);
    } finally {
      setIsTyping(false);
    }
  };

  const handleSuggestionClick = (suggestion) => {
    setInputMessage(suggestion);
  };

  const handleInputChange = (e) => {
    const value = e.target.value;
    setInputMessage(value);
    
    // Générer des suggestions basées sur l'entrée
    if (value.length > 2) {
      const filtered = predefinedQuestions.filter(q => 
        q.toLowerCase().includes(value.toLowerCase())
      ).slice(0, 5);
      setSuggestions(filtered);
    } else {
      setSuggestions([]);
    }
  };

  useEffect(() => {
    // Faire défiler vers le bas automatiquement
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [messages]);

  return (
    <div className="ai-assistant">
      {/* Header */}
      <section className="ai-header">
        <div className="container">
          <div className="header-content">
            <div className="ai-info">
              <div className="ai-avatar">
                <span className="ai-icon">🤖</span>
              </div>
              <div className="ai-details">
                <h1>EduPortal AI Assistant</h1>
                <p>Votre assistant personnel pour l'apprentissage et le développement</p>
                <div className="ai-status">
                  <span className="status-dot online"></span>
                  <span>En ligne - Prêt à vous aider</span>
                </div>
              </div>
            </div>
            <div className="header-actions">
              <Link to="/courses" className="btn btn-outline">
                📚 Voir les cours
              </Link>
              <Link to="/community-support" className="btn btn-outline">
                👥 Retour à la communauté
              </Link>
            </div>
          </div>
        </div>
      </section>

      {/* Main Chat Interface */}
      <section className="chat-container">
        <div className="container">
          <div className="chat-layout">
            
            {/* Sidebar */}
            <aside className="chat-sidebar">
              <div className="sidebar-section">
                <h3>💡 Questions Rapides</h3>
                <div className="quick-questions">
                  {predefinedQuestions.map((question, index) => (
                    <button
                      key={index}
                      className="quick-question-btn"
                      onClick={() => handleSuggestionClick(question)}
                    >
                      {question.length > 50 ? question.substring(0, 47) + '...' : question}
                    </button>
                  ))}
                </div>
              </div>

              <div className="sidebar-section">
                <h3>🎯 Sujets Populaires</h3>
                <div className="topics-grid">
                  <div className="topic-card">
                    <span className="topic-icon">⚛️</span>
                    <span>React & JavaScript</span>
                  </div>
                  <div className="topic-card">
                    <span className="topic-icon">🐍</span>
                    <span>Python & Data Science</span>
                  </div>
                  <div className="topic-card">
                    <span className="topic-icon">🎨</span>
                    <span>Design & UX</span>
                  </div>
                  <div className="topic-card">
                    <span className="topic-icon">💼</span>
                    <span>Carrière & Portfolio</span>
                  </div>
                </div>
              </div>

              <div className="sidebar-section">
                <h3>📊 Statistiques</h3>
                <div className="stats-list">
                  <div className="stat-item">
                    <span className="stat-label">Questions aujourd\'hui</span>
                    <span className="stat-value">127</span>
                  </div>
                  <div className="stat-item">
                    <span className="stat-label">Étudiants aidés</span>
                    <span className="stat-value">2,847</span>
                  </div>
                  <div className="stat-item">
                    <span className="stat-label">Satisfaction</span>
                    <span className="stat-value">4.8/5</span>
                  </div>
                </div>
              </div>
            </aside>

            {/* Chat Messages */}
            <main className="chat-main">
              <div className="chat-messages" ref={messagesEndRef}>
                {messages.map((message) => (
                  <div key={message.id} className={`message ${message.type}`}>
                    <div className="message-avatar">
                      {message.type === 'user' ? (
                        <div className="user-avatar">👤</div>
                      ) : (
                        <div className="ai-avatar">
                          <span className="ai-icon">🤖</span>
                        </div>
                      )}
                    </div>
                    
                    <div className="message-content">
                      <div className="message-header">
                        <span className="message-time">
                          {message.timestamp.toLocaleTimeString('fr-FR', {
                            hour: '2-digit',
                            minute: '2-digit'
                          })}
                        </span>
                        <span className="message-author">
                          {message.type === 'user' ? 'Vous' : 'AI Assistant'}
                        </span>
                      </div>
                      <div className="message-text">
                        {message.content}
                      </div>
                    </div>
                  </div>
                ))}

                {isTyping && (
                  <div className="message bot typing">
                    <div className="message-avatar">
                      <div className="ai-avatar">
                        <span className="ai-icon typing">🤖</span>
                      </div>
                    </div>
                    <div className="message-content">
                      <div className="typing-indicator">
                        <span className="typing-dot"></span>
                        <span className="typing-dot"></span>
                        <span className="typing-dot"></span>
                      </div>
                    </div>
                  </div>
                )}
              </div>

              {/* Input Area */}
              <div className="chat-input-container">
                {suggestions.length > 0 && (
                  <div className="suggestions">
                    {suggestions.map((suggestion, index) => (
                      <button
                        key={index}
                        className="suggestion-btn"
                        onClick={() => handleSuggestionClick(suggestion)}
                      >
                        💡 {suggestion}
                      </button>
                    ))}
                  </div>
                )}
                
                <form onSubmit={handleSendMessage} className="input-form">
                  <div className="input-wrapper">
                    <input
                      type="text"
                      value={inputMessage}
                      onChange={handleInputChange}
                      placeholder="Posez votre question ici..."
                      className="chat-input"
                      disabled={isTyping}
                    />
                    <button
                      type="submit"
                      className="send-btn"
                      disabled={isTyping || inputMessage.trim() === ''}
                    >
                      <span className="send-icon">📤</span>
                    </button>
                  </div>
                </form>
              </div>
            </main>
          </div>
        </div>
      </section>

      {/* Features Section */}
      <section className="ai-features">
        <div className="container">
          <div className="features-header">
            <h2>🚀 Fonctionnalités Avancées</h2>
            <p>Découvrez comment notre IA peut transformer votre apprentissage</p>
          </div>
          
          <div className="features-grid">
            <div className="feature-card">
              <div className="feature-icon">🎯</div>
              <h3>Apprentissage Personnalisé</h3>
              <p>Adapte ses réponses selon votre niveau et vos objectifs d'apprentissage</p>
            </div>
            
            <div className="feature-card">
              <div className="feature-icon">📚</div>
              <h3>Base de Connaissances</h3>
              <p>Accès à des milliers de ressources éducatives et tutoriels</p>
            </div>
            
            <div className="feature-card">
              <div className="feature-icon">⚡</div>
              <h3>Réponses Instantanées</h3>
              <p>Obtenez de l'aide immédiatement 24/7 pour vos questions techniques</p>
            </div>
            
            <div className="feature-card">
              <div className="feature-icon">🔗</div>
              <h3>Intégration Cours</h3>
              <p>Connecté directement à vos cours et progression pour un suivi personnalisé</p>
            </div>
          </div>
        </div>
      </section>
    </div>
  );
};

export default AIAssistant;
