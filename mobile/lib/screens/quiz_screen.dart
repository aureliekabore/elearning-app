import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  final String quizId;
  final String? fromRoute; // Ajout pour savoir d'où on vient
  
  const QuizScreen({
    super.key,
    required this.quizId,
    this.fromRoute,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  List<int?> _userAnswers = [];
  bool _isCompleted = false;
  bool _isLoading = true;
  bool _hasValidated = false;
  
  // Contenu réel du quiz
  late List<Map<String, dynamic>> _questions;
  late String _quizTitle;
  late String _quizDescription;

  @override
  void initState() {
    super.initState();
    _loadQuizContent();
  }

  Future<void> _loadQuizContent() async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    setState(() {
      switch (widget.quizId) {
        case '2':
          _quizTitle = 'UI/UX Design Quiz';
          _quizDescription = 'Test your design and ergonomics knowledge';
          _questions = [
            {
              'question': 'What does UI stand for in UI/UX?',
              'options': ['User Identity', 'User Interface', 'Universal Integration', 'Unified Identity'],
              'correct': 1,
              'explanation': 'UI stands for User Interface.',
              'difficulty': 'Easy', 'category': 'Definition', 'time': '1 min'
            },
            {
              'question': 'Which tool is primarily used for prototyping?',
              'options': ['Photoshop', 'VS Code', 'Figma', 'Word'],
              'correct': 2,
              'explanation': 'Figma is the industry standard for web/mobile prototyping.',
              'difficulty': 'Easy', 'category': 'Tools', 'time': '1 min'
            },
            {
              'question': 'What is affordance?',
              'options': ['The price of a UI', 'An object\'s ability to suggest its use', 'A color palette', 'A text font'],
              'correct': 1,
              'explanation': 'Affordance is the property of an object that intuitively suggests how to use it (e.g., a button looking clickable).',
              'difficulty': 'Hard', 'category': 'Concepts', 'time': '2 min'
            },
            {
              'question': 'What is the rule for the ideal touch target size on mobile?',
              'options': ['At least 44x44 points', 'Exactly 10x10 pixels', 'It doesn\'t matter', 'At least 100x100 points'],
              'correct': 0,
              'explanation': 'Apple and Google recommend a touch target size of at least 44x44 or 48x48 points.',
              'difficulty': 'Medium', 'category': 'Accessibility', 'time': '2 min'
            },
            {
              'question': 'What is a "Wireframe"?',
              'options': ['A network cable', 'A low-fidelity functional mockup', 'A finalized high-definition design', 'A user test'],
              'correct': 1,
              'explanation': 'A wireframe is the visual skeleton (low-fidelity) of the interface.',
              'difficulty': 'Easy', 'category': 'Process', 'time': '1 min'
            }
          ];
          break;
        case '3':
          _quizTitle = 'React Native Quiz';
          _quizDescription = 'Test your React Native knowledge';
          _questions = [
            {
              'question': 'Which component does React Native use to display text?',
              'options': ['<span>', '<Text>', '<p>', '<String>'],
              'correct': 1,
              'explanation': '<Text> is the core component for displaying text in React Native.',
              'difficulty': 'Easy', 'category': 'Components', 'time': '1 min'
            },
            {
              'question': 'Which hook is used to manage local state?',
              'options': ['useProps', 'useEffect', 'useState', 'useLocalState'],
              'correct': 2,
              'explanation': 'useState is the primary hook for managing state in functional components.',
              'difficulty': 'Medium', 'category': 'Hooks', 'time': '1 min'
            },
            {
              'question': 'Which component replaces the HTML "div" in React Native?',
              'options': ['<View>', '<Section>', '<Container>', '<Box>'],
              'correct': 0,
              'explanation': '<View> is the main container in React Native, equivalent to a <div>.',
              'difficulty': 'Easy', 'category': 'Layout', 'time': '1 min'
            },
            {
              'question': 'What is the default JavaScript engine used by React Native on iOS?',
              'options': ['V8', 'SpiderMonkey', 'JavaScriptCore', 'Hermes'],
              'correct': 2,
              'explanation': 'Historically JavaScriptCore, although Hermes is now the recommended option.',
              'difficulty': 'Hard', 'category': 'Architecture', 'time': '2 min'
            },
          ];
          break;
        case '4':
          _quizTitle = 'Python Quiz - Basics';
          _quizDescription = 'Review the foundations of the Python language';
          _questions = [
            {
              'question': 'How do you declare an empty list in Python?',
              'options': ['list = {}', 'list = []', 'list = ()', 'list = empty'],
              'correct': 1,
              'explanation': 'Square brackets [] are used to initialize an empty list.',
              'difficulty': 'Easy', 'category': 'Syntax', 'time': '1 min'
            },
            {
              'question': 'Which keyword is used to define a function?',
              'options': ['func', 'define', 'def', 'function'],
              'correct': 2,
              'explanation': 'In Python, "def" introduces a function definition.',
              'difficulty': 'Easy', 'category': 'Functions', 'time': '1 min'
            },
            {
              'question': 'What does the function range(5) do?',
              'options': ['Generates numbers 1 to 5', 'Generates numbers 0 to 4', 'Repeats 5 times', 'Creates an array of 5'],
              'correct': 1,
              'explanation': 'range(5) generates a sequence starting at 0 and ending at 4.',
              'difficulty': 'Medium', 'category': 'Loops', 'time': '1 min'
            },
          ];
          break;
        case '5':
          _quizTitle = 'JavaScript Quiz';
          _quizDescription = 'Test your mastery of modern JS';
          _questions = [
            {'question': 'Which of these keywords is used to declare a constant?', 'options': ['var', 'let', 'const', 'static'], 'correct': 2, 'explanation': '"const" is used to declare variables whose reference cannot be reassigned.', 'difficulty': 'Easy', 'category': 'Variables', 'time': '1 min'},
            {'question': 'What does typeof null return?', 'options': ['"null"', '"undefined"', '"string"', '"object"'], 'correct': 3, 'explanation': 'This is a historical JS bug: typeof null returns "object".', 'difficulty': 'Hard', 'category': 'Types', 'time': '2 min'},
            {'question': 'What is the purpose of "===" in Javascript?', 'options': ['Assign a value', 'Compare value only', 'Compare value and type', 'It is a syntax error'], 'correct': 2, 'explanation': 'The === operator checks for strict equality (value + type).', 'difficulty': 'Medium', 'category': 'Operators', 'time': '2 min'},
          ];
          break;
        case '6':
          _quizTitle = 'Advanced CSS Quiz';
          _quizDescription = 'Mastery of Flexbox and Grid';
          _questions = [
            {'question': 'Which CSS property centers an element on the main axis with Flexbox?', 'options': ['align-items: center', 'justify-content: center', 'text-align: center', 'margin: auto'], 'correct': 1, 'explanation': 'justify-content manages alignment on the main axis in Flexbox.', 'difficulty': 'Medium', 'category': 'Flexbox', 'time': '1 min'},
            {'question': 'What is the "z-index" property used for?', 'options': ['Define transparency', 'Manage element stacking order', 'Zoom in on text', 'Create an animation'], 'correct': 1, 'explanation': 'z-index controls the stacking order along the Z axis.', 'difficulty': 'Easy', 'category': 'Position', 'time': '1 min'},
            {'question': 'Which of the following is not a valid selector?', 'options': ['.class', '#id', 'element', '@name'], 'correct': 3, 'explanation': '@name is not a standard CSS selector.', 'difficulty': 'Easy', 'category': 'Selectors', 'time': '1 min'}
          ];
          break;
        case '7':
          _quizTitle = 'Git & GitHub Quiz';
          _quizDescription = 'Test your version control skills';
          _questions = [
            {'question': 'How do you create a new branch?', 'options': ['git branch new', 'git checkout -b new', 'git make branch', 'git switch new'], 'correct': 1, 'explanation': 'git checkout -b and git switch -c create and switch to a new branch.', 'difficulty': 'Medium', 'category': 'Branches', 'time': '1 min'},
            {'question': 'What is the purpose of "git commit"?', 'options': ['Send to the remote server', 'Undo a change', 'Save changes locally', 'Update the code'], 'correct': 2, 'explanation': 'A commit saves the history locally.', 'difficulty': 'Easy', 'category': 'Basics', 'time': '1 min'},
            {'question': 'What is a fork?', 'options': ['A piece of cutlery', 'A code conflict', 'A copy of a public repository', 'A local branch creation'], 'correct': 2, 'explanation': 'On GitHub, a fork is a copy of another user\'s repository.', 'difficulty': 'Medium', 'category': 'GitHub', 'time': '1 min'}
          ];
          break;
        case '8':
          _quizTitle = 'TypeScript Quiz';
          _quizDescription = 'Static typing for the web';
          _questions = [
            {'question': 'Which type can be used for all values?', 'options': ['all', 'any', 'unknown', 'object'], 'correct': 1, 'explanation': '"any" disables type checking (should be avoided!).', 'difficulty': 'Easy', 'category': 'Types', 'time': '1 min'},
            {'question': 'What is an interface in TS?', 'options': ['A graphical component', 'An object structure definition', 'A network module', 'An abstract class'], 'correct': 1, 'explanation': 'An interface defines the contract (structure) that an object must follow.', 'difficulty': 'Medium', 'category': 'Interfaces', 'time': '1 min'},
            {'question': 'How do you specify that a property is optional?', 'options': ['?', '!', '*', 'optional'], 'correct': 0, 'explanation': 'The question mark (?) denotes an optional property (e.g., name?: string).', 'difficulty': 'Easy', 'category': 'Syntax', 'time': '1 min'}
          ];
          break;
        case '9':
          _quizTitle = 'C# and .NET Quiz';
          _quizDescription = 'Test your knowledge of the Microsoft ecosystem';
          _questions = [
            {'question': 'What does the "virtual" keyword mean?', 'options': ['An abstract class', 'An overridable function', 'Virtual reality', 'An interface'], 'correct': 1, 'explanation': '"virtual" indicates that a method can be overridden in a derived class.', 'difficulty': 'Medium', 'category': 'OOP', 'time': '1 min'},
            {'question': 'Which ORM is the most used in .NET?', 'options': ['Hibernate', 'Entity Framework', 'Dapper', 'Prisma'], 'correct': 1, 'explanation': 'Entity Framework Core is the official and most widespread ORM.', 'difficulty': 'Easy', 'category': 'Data', 'time': '1 min'},
            {'question': 'What is LINQ used for?', 'options': ['Linking files', 'Creating APIs', 'Querying data collections', 'Securing the application'], 'correct': 2, 'explanation': 'Language Integrated Query (LINQ) provides SQL-like syntax to query arrays/collections.', 'difficulty': 'Hard', 'category': 'Syntax', 'time': '2 min'}
          ];
          break;
        case '10':
          _quizTitle = 'Advanced SQL Quiz';
          _quizDescription = 'Complex data manipulation';
          _questions = [
            {'question': 'Which statement combines rows from two or more tables?', 'options': ['MERGE', 'CONNECT', 'JOIN', 'LINK'], 'correct': 2, 'explanation': 'JOIN (INNER, LEFT, RIGHT) merges columns from two tables based on a related column.', 'difficulty': 'Easy', 'category': 'Queries', 'time': '1 min'},
            {'question': 'What does GROUP BY do?', 'options': ['Groups the interface', 'Sorts results', 'Groups rows that have the same values', 'Creates a table'], 'correct': 2, 'explanation': 'GROUP BY is often used with aggregate functions (COUNT, MAX, SUM).', 'difficulty': 'Medium', 'category': 'Aggregation', 'time': '1 min'},
            {'question': 'What is the difference between WHERE and HAVING?', 'options': ['HAVING applies after a GROUP BY', 'WHERE is faster', 'There is no difference', 'WHERE is just for JOINs'], 'correct': 0, 'explanation': 'HAVING allows filtering of aggregated results from a GROUP BY.', 'difficulty': 'Hard', 'category': 'Filtering', 'time': '2 min'}
          ];
          break;        case '11':
          _quizTitle = 'Vue.js Quiz';
          _quizDescription = 'Progressive Web Framework';
          _questions = [
            {'question': 'Which directive creates a loop?', 'options': ['v-if', 'v-for', 'v-model', 'v-bind'], 'correct': 1, 'explanation': 'v-for allows iterating over an array in the template.', 'difficulty': 'Easy', 'category': 'Directives', 'time': '1 min'},
            {'question': 'What is vue-router used for?', 'options': ['Manage WiFi network', 'Manage CSS transitions', 'Manage URLs and pages', 'Compile code'], 'correct': 2, 'explanation': 'vue-router is the official routing library.', 'difficulty': 'Easy', 'category': 'Ecosystem', 'time': '1 min'},
            {'question': 'Which lifecycle hook is best for making an API call on startup?', 'options': ['created / mounted', 'destroyed', 'updated', 'beforeMount'], 'correct': 0, 'explanation': 'Data is typically fetched in the created or mounted hooks.', 'difficulty': 'Medium', 'category': 'Lifecycle', 'time': '1 min'}
          ];
          break;
        case '12':
          _quizTitle = 'Docker Quiz';
          _quizDescription = 'Application Containerization';
          _questions = [
            {'question': 'How do you build a local Docker image?', 'options': ['docker create', 'docker build', 'docker start', 'docker run'], 'correct': 1, 'explanation': 'docker build creates the image from a Dockerfile.', 'difficulty': 'Medium', 'category': 'CLI', 'time': '1 min'},
            {'question': 'What is a "docker-compose.yml" file?', 'options': ['A container', 'A build file', 'A multi-container configuration file', 'A web server'], 'correct': 2, 'explanation': 'Docker Compose orchestrates the launch of multiple containers together.', 'difficulty': 'Medium', 'category': 'Orchestration', 'time': '1 min'},
            {'question': 'How do you list active containers?', 'options': ['docker list', 'docker ps', 'docker active', 'docker show'], 'correct': 1, 'explanation': 'docker ps lists the running instances.', 'difficulty': 'Easy', 'category': 'CLI', 'time': '1 min'}
          ];
          break;
        case '13':
          _quizTitle = 'Node.js Quiz';
          _quizDescription = 'Run JavaScript on the server';
          _questions = [
            {'question': 'What is npm?', 'options': ['A web framework', 'Node Package Manager', 'An HTTP server', 'A database'], 'correct': 1, 'explanation': 'Node Package Manager allows you to install dependencies.', 'difficulty': 'Easy', 'category': 'Ecosystem', 'time': '1 min'},
            {'question': 'How do you tell Node to export a module (CommonJS)?', 'options': ['export.module =', 'module.exports =', 'send.module =', 'require()'], 'correct': 1, 'explanation': 'In CommonJS, you assign what you want to export to module.exports.', 'difficulty': 'Medium', 'category': 'Modules', 'time': '1 min'},
            {'question': 'Which object contains system environment variables?', 'options': ['process.env', 'global.env', 'os.env', 'node.env'], 'correct': 0, 'explanation': 'Environment variables (.env) are accessible via process.env.', 'difficulty': 'Medium', 'category': 'Core', 'time': '1 min'}
          ];
          break;
        case '14':
          _quizTitle = 'Web Security Quiz';
          _quizDescription = 'Principles and vulnerabilities';
          _questions = [
            {'question': 'What does XSS stand for?', 'options': ['Extensible Style Sheets', 'Cross-Site Scripting', 'XML Simple Server', 'X-Secure Socket'], 'correct': 1, 'explanation': 'An XSS vulnerability allows injecting malicious JS into a site.', 'difficulty': 'Easy', 'category': 'Vulnerabilities', 'time': '1 min'},
            {'question': 'What is a "JWT Token" used for?', 'options': ['Buying crypto', 'Encrypting passwords', 'Stateless API request authentication', 'A new network protocol'], 'correct': 2, 'explanation': 'JSON Web Token enables stateless identity verification.', 'difficulty': 'Medium', 'category': 'Auth', 'time': '1 min'},
            {'question': 'What is password salting?', 'options': ['Adding it to a cookie', 'Adding random characters before hashing', 'Encrypting it in base64', 'Verifying it via email'], 'correct': 1, 'explanation': 'Salting prevents rainbow table attacks on hashes.', 'difficulty': 'Hard', 'category': 'Cryptography', 'time': '2 min'}
          ];
          break;
        case '15':
          _quizTitle = 'GraphQL Quiz';
          _quizDescription = 'Typed API for complex data';
          _questions = [
            {'question': 'Which concept is the equivalent of a GET (REST) in GraphQL?', 'options': ['Mutation', 'Query', 'Subscription', 'Fetch'], 'correct': 1, 'explanation': 'A Query is used to fetch data without altering it.', 'difficulty': 'Easy', 'category': 'Operations', 'time': '1 min'},
            {'question': 'Which concept is used to modify data?', 'options': ['Mutation', 'Insert', 'Update', 'Action'], 'correct': 0, 'explanation': 'A GraphQL Mutation handles creation (POST), updates (PUT), and deletion.', 'difficulty': 'Easy', 'category': 'Operations', 'time': '1 min'},
            {'question': 'What is a Resolver?', 'options': ['A security plugin', 'A function that populates the requested data', 'The tool that compiles GraphQL', 'A database'], 'correct': 1, 'explanation': 'A Resolver determines how to extract the actual data for a field in the schema.', 'difficulty': 'Hard', 'category': 'Architecture', 'time': '2 min'}
          ];
          break;
        case '16':
          _quizTitle = 'Firebase Quiz';
          _quizDescription = 'Backend-As-A-Service by Google';
          _questions = [
            {'question': 'What format does Firestore use to store data?', 'options': ['SQL Tables', 'NoSQL Documents (JSON)', 'CSV Files', 'Graphs'], 'correct': 1, 'explanation': 'Cloud Firestore is a Document-oriented NoSQL database.', 'difficulty': 'Easy', 'category': 'Database', 'time': '1 min'},
            {'question': 'Which Firebase product handles sign-ins (Email, Google, Facebook)?', 'options': ['Firebase Connect', 'Firebase Identity', 'Firebase Auth', 'Firebase Users'], 'correct': 2, 'explanation': 'Firebase Authentication offers complete authentication infrastructure.', 'difficulty': 'Easy', 'category': 'Services', 'time': '1 min'},
            {'question': 'What are Cloud Functions used for?', 'options': ['Creating the UI', 'Hosting static pages', 'Running serverless backend code', 'Storing images'], 'correct': 2, 'explanation': 'They are Serverless functions that react to Firebase events.', 'difficulty': 'Medium', 'category': 'Services', 'time': '1 min'}
          ];
          break;
        case '17':
          _quizTitle = 'AWS Cloud Quiz';
          _quizDescription = 'Amazon Cloud Services';
          _questions = [
            {'question': 'Which service offers virtual servers?', 'options': ['S3', 'EC2', 'RDS', 'Lambda'], 'correct': 1, 'explanation': 'Elastic Compute Cloud (EC2) hosts your virtual machines.', 'difficulty': 'Medium', 'category': 'Compute', 'time': '1 min'},
            {'question': 'S3 is primarily a service for...', 'options': ['Game Servers', 'Databases', 'Object/File Storage', 'CDN Networks'], 'correct': 2, 'explanation': 'S3 allows massive storage of static files (Images, Videos).', 'difficulty': 'Easy', 'category': 'Storage', 'time': '1 min'},
            {'question': 'Which service hosts managed SQL (Postgres, MySQL)?', 'options': ['RDS', 'DynamoDB', 'ElastiCache', 'Route53'], 'correct': 0, 'explanation': 'Relational Database Service (RDS) manages your SQL databases.', 'difficulty': 'Medium', 'category': 'Database', 'time': '1 min'}
          ];
          break;
        case '18':
          _quizTitle = 'Angular Quiz';
          _quizDescription = 'Google\'s robust framework';
          _questions = [
            {'question': 'Which language is required in modern Angular?', 'options': ['Dart', 'CoffeeScript', 'TypeScript', 'Elm'], 'correct': 2, 'explanation': 'Angular was built entirely on TypeScript.', 'difficulty': 'Easy', 'category': 'Language', 'time': '1 min'},
            {'question': 'Which decorator creates a component?', 'options': ['@Component', '@Injectable', '@Module', '@View'], 'correct': 0, 'explanation': '@Component() is the metadata for Angular components.', 'difficulty': 'Easy', 'category': 'Decorators', 'time': '1 min'},
            {'question': 'RxJS (Observables) is widely used in Angular for:', 'options': ['The UI (HTML)', 'Forms', 'Asynchronous programming (HTTP, Events)', 'Replacing TypeScript'], 'correct': 2, 'explanation': 'RxJS is native to Angular for handling all asynchronous streams.', 'difficulty': 'Medium', 'category': 'Architecture', 'time': '2 min'}
          ];
          break;
        case '19':
          _quizTitle = 'Swift & iOS Quiz';
          _quizDescription = 'Development for the Apple ecosystem';
          _questions = [
            {'question': 'What is Apple\'s most recent framework for building UIs?', 'options': ['UIKit', 'SwiftUI', 'CocoaTouch', 'Objective-C'], 'correct': 1, 'explanation': 'SwiftUI is Apple\'s new declarative framework.', 'difficulty': 'Medium', 'category': 'UI', 'time': '1 min'},
            {'question': 'How do you declare an immutable variable (constant) in Swift?', 'options': ['var', 'const', 'val', 'let'], 'correct': 3, 'explanation': '"let" creates a constant (immutable) in Swift, unlike "var" (mutable).', 'difficulty': 'Easy', 'category': 'Syntax', 'time': '1 min'},
            {'question': 'Which optional type prevents crashes due to null values?', 'options': ['Optionals (?)', 'Pointers (*)', 'Guards', 'Unsafe'], 'correct': 0, 'explanation': 'Optionals (e.g., String?) force the developer to handle the possibility of "nil".', 'difficulty': 'Medium', 'category': 'Types', 'time': '1 min'}
          ];
          break;
        case '20':
          _quizTitle = 'Kotlin & Android Quiz';
          _quizDescription = 'Mobile Development on Android';
          _questions = [
            {'question': 'Which new (declarative) UI replaces XML Views?', 'options': ['Flutter', 'Jetpack Compose', 'Android Studio', 'XML Render'], 'correct': 1, 'explanation': 'Jetpack Compose is the modern standard for Android UI in Kotlin.', 'difficulty': 'Medium', 'category': 'UI', 'time': '1 min'},
            {'question': 'How do you declare a mutable variable in Kotlin?', 'options': ['let', 'const', 'var', 'val'], 'correct': 2, 'explanation': '"var" is for a reassignable variable, and "val" is for an immutable one.', 'difficulty': 'Easy', 'category': 'Syntax', 'time': '1 min'},
            {'question': 'What is a Coroutine?', 'options': ['An audio file', 'A database', 'A lightweight thread for asynchrony', 'A virus attack'], 'correct': 2, 'explanation': 'Kotlin coroutines greatly simplify network requests and multithreading.', 'difficulty': 'Hard', 'category': 'Concurrency', 'time': '2 min'}
          ];
          break;
        case '1':
        default:
          _quizTitle = 'Flutter Quiz - Module 3';
          _quizDescription = 'Test your knowledge of Flutter basics';
          _questions = [
            {
              'question': 'Which command creates a new Flutter project?',
              'options': ['flutter create', 'flutter new', 'flutter init', 'flutter start'],
              'correct': 0,
              'explanation': 'The "flutter create" command is used to create a new Flutter project.',
              'difficulty': 'Easy', 'category': 'Installation', 'time': '2 min'
            },
            {
              'question': 'Which widget is used to arrange elements horizontally?',
              'options': ['Column', 'Row', 'Stack', 'Container'],
              'correct': 1,
              'explanation': 'Row arranges widgets horizontally, Column vertically.',
              'difficulty': 'Easy', 'category': 'Layout', 'time': '1 min'
            },
            {
              'question': 'Which method must be called to update the UI in a StatefulWidget?',
              'options': ['updateUI()', 'setState()', 'refresh()', 'rebuild()'],
              'correct': 1,
              'explanation': 'setState() triggers the widget to rebuild.',
              'difficulty': 'Easy', 'category': 'State Management', 'time': '2 min'
            },
            {
              'question': 'Which language is used for developing with Flutter?',
              'options': ['Java', 'Swift', 'Dart', 'Kotlin'],
              'correct': 2,
              'explanation': 'Flutter uses the Dart programming language.',
              'difficulty': 'Easy', 'category': 'Language', 'time': '1 min'
            },
            {
              'question': 'What is the role of the MaterialApp widget?',
              'options': ['Manage styles', 'Define the app structure', 'Create animations', 'Manage images'],
              'correct': 1,
              'explanation': 'MaterialApp is the root widget that configures a Material Design app.',
              'difficulty': 'Medium', 'category': 'Architecture', 'time': '2 min'
            }
          ];
          break;
      }
      
      _userAnswers = List.filled(_questions.length, null);
      _isLoading = false;
    });
  }

  void _selectAnswer(int selectedIndex) {
    if (_hasValidated) return; // Impossible de changer après validation
    setState(() {
      _userAnswers[_currentQuestionIndex] = selectedIndex;
    });
  }

  void _primaryAction() {
    if (!_hasValidated) {
      if (_userAnswers[_currentQuestionIndex] != null) {
        setState(() {
          _hasValidated = true;
        });
      }
    } else {
      _nextQuestion();
    }
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _hasValidated = false;
      });
    } else {
      _calculateScore();
    }
  }

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
        _hasValidated = _userAnswers[_currentQuestionIndex] != null;
      });
    }
  }

  void _calculateScore() {
    int correct = 0;
    for (int i = 0; i < _questions.length; i++) {
      if (_userAnswers[i] == _questions[i]['correct']) {
        correct++;
      }
    }
    setState(() {
      _score = correct;
      _isCompleted = true;
    });
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'facile':
        return Colors.green;
      case 'moyen':
        return Colors.orange;
      case 'difficile':
        return Colors.red;
      default:
        return const Color(0xFF6366F1);
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _userAnswers = List.filled(_questions.length, null);
      _isCompleted = false;
      _hasValidated = false;
    });
  }

  String _getScoreMessage() {
    double percentage = (_score / _questions.length) * 100;
    
    if (percentage >= 90) return 'Excellent! 🎉';
    if (percentage >= 70) return 'Very good! 👏';
    if (percentage >= 50) return 'Good! 👍';
    if (percentage >= 30) return 'Could be better 💪';
    return 'Needs review 📚';
  }

  Color _getScoreColor() {
    double percentage = (_score / _questions.length) * 100;
    if (percentage >= 90) return Colors.green;
    if (percentage >= 70) return Colors.blue;
    if (percentage >= 50) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(_isCompleted ? 'Results' : _quizTitle),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF1F2937),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Navigation simple et directe
            Navigator.pop(context);
          },
        ),
      ),
      body: _isCompleted ? _buildResultsScreen() : _buildQuizScreen(),
    );
  }

  Widget _buildQuizScreen() {
    final currentQuestion = _questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / _questions.length;

    return Column(
      children: [
        // Header avec progression
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${_currentQuestionIndex + 1} of ${_questions.length}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6366F1),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getDifficultyColor(currentQuestion['difficulty']),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      currentQuestion['difficulty'],
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF6366F1)),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${(progress * 100).toInt()}% completed',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  Text(
                    currentQuestion['time'],
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Question
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Catégorie
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6366F1).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    currentQuestion['category'],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6366F1),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Texte de la question
                Text(
                  currentQuestion['question'],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                    height: 1.4,
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // Options
                ...currentQuestion['options'].asMap().entries.map((entry) {
                  final index = entry.key;
                  final option = entry.value;
                  final isSelected = _userAnswers[_currentQuestionIndex] == index;
                  final isCorrectAnswer = index == currentQuestion['correct'];
                  
                  Color borderColor = Colors.grey.shade300;
                  Color bgColor = Colors.white;
                  Color iconColor = Colors.grey.shade300;
                  IconData? icon;
                  
                  if (_hasValidated) {
                    if (isCorrectAnswer) {
                      borderColor = Colors.green;
                      bgColor = Colors.green.withOpacity(0.1);
                      iconColor = Colors.green;
                      icon = Icons.check_circle;
                    } else if (isSelected) {
                      borderColor = Colors.red;
                      bgColor = Colors.red.withOpacity(0.1);
                      iconColor = Colors.red;
                      icon = Icons.cancel;
                    } else {
                        // Options non-sélectionnées et non-correctes restent normales
                    }
                  } else {
                    if (isSelected) {
                      borderColor = const Color(0xFF6366F1);
                      bgColor = const Color(0xFF6366F1).withOpacity(0.1);
                      iconColor = const Color(0xFF6366F1);
                      icon = Icons.check;
                    }
                  }
                  
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: GestureDetector(
                      onTap: () => _selectAnswer(index),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: bgColor,
                          border: Border.all(
                            color: borderColor,
                            width: (isSelected || (_hasValidated && isCorrectAnswer)) ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: borderColor.withOpacity(0.2),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ]
                              : [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 5,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: (isSelected || (_hasValidated && isCorrectAnswer))
                                    ? borderColor
                                    : Colors.grey.shade300,
                                border: Border.all(
                                  color: borderColor,
                                ),
                              ),
                              child: Center(
                                child: (icon != null)
                                    ? Icon(
                                        icon,
                                        color: Colors.white,
                                        size: 16,
                                      )
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                option,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: (isSelected || (_hasValidated && isCorrectAnswer))
                                      ? borderColor
                                      : Colors.grey.shade700,
                                  fontWeight: (isSelected || (_hasValidated && isCorrectAnswer))
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
                
                if (_hasValidated) ...[
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: (_userAnswers[_currentQuestionIndex] == currentQuestion['correct']) ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          (_userAnswers[_currentQuestionIndex] == currentQuestion['correct']) ? 'Excellent answer!' : 'Oops, that\'s incorrect!',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: (_userAnswers[_currentQuestionIndex] == currentQuestion['correct']) ? Colors.green : Colors.red,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          currentQuestion['explanation'],
                          style: const TextStyle(fontSize: 14, color: Color(0xFF1F2937), height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ]
              ],
            ),
          ),
        ),

        // Navigation
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Row(
            children: [
              if (_currentQuestionIndex > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: _previousQuestion,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Color(0xFF6366F1)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Previous',
                      style: TextStyle(
                        color: Color(0xFF6366F1),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              if (_currentQuestionIndex > 0) const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: _userAnswers[_currentQuestionIndex] != null
                      ? _primaryAction
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _hasValidated ? ((_currentQuestionIndex < _questions.length - 1) ? const Color(0xFF6366F1) : Colors.green) : const Color(0xFF6366F1),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    !_hasValidated ? 'Validate' : (_currentQuestionIndex < _questions.length - 1 ? 'Next' : 'Finish'),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResultsScreen() {
    double percentage = (_score / _questions.length) * 100;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Score principal
          Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                // Score circulaire
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _getScoreColor().withOpacity(0.1),
                    border: Border.all(
                      color: _getScoreColor(),
                      width: 3,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$_score',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: _getScoreColor(),
                          ),
                        ),
                        Text(
                          '/${_questions.length}',
                          style: TextStyle(
                            fontSize: 16,
                            color: _getScoreColor(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                Text(
                  _getScoreMessage(),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: _getScoreColor(),
                  ),
                ),
                
                const SizedBox(height: 8),
                
                Text(
                  '${percentage.toInt()}% correct answers',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 30),
          
          // Statistiques détaillées
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Statistics',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: _buildStatItem(
                        '✅',
                        'Correct answers',
                        _score.toString(),
                        Colors.green,
                      ),
                    ),
                    Expanded(
                      child: _buildStatItem(
                        '❌',
                        'Incorrect answers',
                        (_questions.length - _score).toString(),
                        Colors.red,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: _buildStatItem(
                        '⏱️',
                        'Total time',
                        '~${_questions.length * 2} min',
                        Colors.blue,
                      ),
                    ),
                    Expanded(
                      child: _buildStatItem(
                        '📊',
                        'Difficulty',
                        'Mixed',
                        Colors.orange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 30),
          
          // Réponses détaillées
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Review answers',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 16),
                
                ..._questions.asMap().entries.map((entry) {
                  final index = entry.key;
                  final question = entry.value;
                  final userAnswer = _userAnswers[index];
                  final isCorrect = userAnswer == question['correct'];
                  
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isCorrect 
                            ? Colors.green.withOpacity(0.1)
                            : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isCorrect ? Colors.green : Colors.red,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                isCorrect ? Icons.check_circle : Icons.cancel,
                                color: isCorrect ? Colors.green : Colors.red,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Question ${index + 1}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isCorrect ? Colors.green : Colors.red,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            question['question'],
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Your answer: ${userAnswer != null ? question['options'][userAnswer] : 'Not answered'}',
                            style: TextStyle(
                              fontSize: 12,
                              color: isCorrect ? Colors.green : Colors.red,
                            ),
                          ),
                          if (!isCorrect) ...[
                            const SizedBox(height: 4),
                            Text(
                              'Correct answer: ${question['options'][question['correct']]}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.green,
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Text(
                            question['explanation'],
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
          
          const SizedBox(height: 30),
          
          // Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: Color(0xFF6366F1)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Back to Quizzes',
                    style: TextStyle(
                      color: Color(0xFF6366F1),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: _restartQuiz,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6366F1),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Restart',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String icon, String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            icon,
            style: TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

}
