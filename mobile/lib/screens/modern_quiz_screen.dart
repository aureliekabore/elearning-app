import 'package:flutter/material.dart';

class ModernQuizScreen extends StatefulWidget {
  final String quizId;
  final String? fromRoute;
  
  const ModernQuizScreen({
    super.key,
    required this.quizId,
    this.fromRoute,
  });

  @override
  State<ModernQuizScreen> createState() => _ModernQuizScreenState();
}

class _ModernQuizScreenState extends State<ModernQuizScreen> with TickerProviderStateMixin {
  int _currentQuestionIndex = 0;
  int _score = 0;
  List<int?> _userAnswers = [];
  bool _isCompleted = false;
  bool _isLoading = true;
  bool _hasValidated = false;
  
  late List<Map<String, dynamic>> _questions;
  late String _quizTitle;
  late String _quizDescription;
  
  late AnimationController _slideController;
  late AnimationController _progressController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeInOut,
    ));
    
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    ));
    
    _loadQuizContent();
    _progressController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _progressController.dispose();
    super.dispose();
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
              'difficulty': 'Easy',
              'category': 'Definition',
              'time': '1 min'
            },
            {
              'question': 'Which principle focuses on making designs easy to understand?',
              'options': ['Complexity', 'Simplicity', 'Brightness', 'Volume'],
              'correct': 1,
              'explanation': 'Simplicity is a key principle in UI/UX design.',
              'difficulty': 'Easy',
              'category': 'Principles',
              'time': '1 min'
            },
            {
              'question': 'What is the purpose of user testing?',
              'options': ['To impress clients', 'To gather user feedback', 'To increase costs', 'To delay projects'],
              'correct': 1,
              'explanation': 'User testing helps gather valuable feedback from actual users.',
              'difficulty': 'Medium',
              'category': 'Testing',
              'time': '2 mins'
            },
          ];
          break;
        case '3':
          _quizTitle = 'Web Development Quiz';
          _quizDescription = 'Challenge your web development skills';
          _questions = [
            {
              'question': 'What does HTML stand for?',
              'options': ['Hyper Text Markup Language', 'High Tech Modern Language', 'Home Tool Markup Language', 'Hyperlinks and Text Markup Language'],
              'correct': 0,
              'explanation': 'HTML stands for Hyper Text Markup Language.',
              'difficulty': 'Easy',
              'category': 'Basics',
              'time': '1 min'
            },
            {
              'question': 'Which CSS property is used to change the text color?',
              'options': ['text-color', 'color', 'font-color', 'text-style'],
              'correct': 1,
              'explanation': 'The color property is used to change the text color in CSS.',
              'difficulty': 'Easy',
              'category': 'CSS',
              'time': '1 min'
            },
            {
              'question': 'What is the purpose of responsive design?',
              'options': ['To make websites load faster', 'To make websites work on all devices', 'To increase security', 'To improve SEO'],
              'correct': 1,
              'explanation': 'Responsive design ensures websites work well on all device sizes.',
              'difficulty': 'Medium',
              'category': 'Design',
              'time': '2 mins'
            },
          ];
          break;
        default:
          _quizTitle = 'General Knowledge Quiz';
          _quizDescription = 'Test your general knowledge';
          _questions = [
            {
              'question': 'What is the capital of France?',
              'options': ['London', 'Berlin', 'Paris', 'Madrid'],
              'correct': 2,
              'explanation': 'Paris is the capital of France.',
              'difficulty': 'Easy',
              'category': 'Geography',
              'time': '1 min'
            },
            {
              'question': 'Which planet is known as the Red Planet?',
              'options': ['Venus', 'Mars', 'Jupiter', 'Saturn'],
              'correct': 1,
              'explanation': 'Mars is known as the Red Planet due to iron oxide on its surface.',
              'difficulty': 'Easy',
              'category': 'Science',
              'time': '1 min'
            },
          ];
          break;
      }
      
      _userAnswers = List<int?>.filled(_questions.length, null);
      _isLoading = false;
    });
  }

  void _selectAnswer(int answerIndex) {
    if (_hasValidated) return;
    
    setState(() {
      _userAnswers[_currentQuestionIndex] = answerIndex;
    });
  }

  void _validateAnswer() {
    setState(() {
      _hasValidated = true;
      _score += (_userAnswers[_currentQuestionIndex] == _questions[_currentQuestionIndex]['correct']) ? 1 : 0;
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      _slideController.forward().then((_) {
        setState(() {
          _currentQuestionIndex++;
          _hasValidated = false;
        });
        _slideController.reset();
      });
    } else {
      _completeQuiz();
    }
  }

  void _completeQuiz() {
    setState(() {
      _isCompleted = true;
    });
  }

  void _restartQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _userAnswers = List<int?>.filled(_questions.length, null);
      _isCompleted = false;
      _hasValidated = false;
    });
    _progressController.reset();
    _progressController.forward();
  }

  Color _getScoreColor() {
    double percentage = (_score / _questions.length) * 100;
    if (percentage >= 80) return const Color(0xFF10B981);
    if (percentage >= 60) return const Color(0xFFF59E0B);
    return const Color(0xFFEF4444);
  }

  String _getScoreMessage() {
    double percentage = (_score / _questions.length) * 100;
    if (percentage >= 80) return 'Excellent!';
    if (percentage >= 60) return 'Good Job!';
    if (percentage >= 40) return 'Keep Learning!';
    return 'Try Again!';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: _isLoading ? _buildLoadingScreen() : _isCompleted ? _buildResultsScreen() : _buildQuizScreen(),
    );
  }

  Widget _buildLoadingScreen() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
        ),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              strokeWidth: 3,
            ),
            SizedBox(height: 24),
            Text(
              'Loading Quiz...',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizScreen() {
    final currentQuestion = _questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / _questions.length;
    
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildModernHeader(),
            _buildProgressBar(progress),
            Expanded(
              child: SlideTransition(
                position: _slideAnimation,
                child: _buildQuestionCard(currentQuestion),
              ),
            ),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildModernHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
          ),
          Text(
            _quizTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${_currentQuestionIndex + 1}/${_questions.length}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar(double progress) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: AnimatedBuilder(
        animation: _progressAnimation,
        builder: (context, child) {
          return LinearProgressIndicator(
            value: progress * _progressAnimation.value,
            backgroundColor: Colors.white.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          );
        },
      ),
    );
  }

  Widget _buildQuestionCard(Map<String, dynamic> question) {
    return Container(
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
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildQuestionHeader(question),
            const SizedBox(height: 24),
            _buildOptionsList(question),
            if (_hasValidated) ...[
              const SizedBox(height: 20),
              _buildExplanation(question),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionHeader(Map<String, dynamic> question) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF6366F1).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            question['category'],
            style: const TextStyle(
              color: Color(0xFF6366F1),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          question['question'],
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildOptionsList(Map<String, dynamic> question) {
    return Column(
      children: question['options'].asMap().entries.map((entry) {
        final index = entry.key;
        final option = entry.value;
        final isSelected = _userAnswers[_currentQuestionIndex] == index;
        final isCorrect = question['correct'] == index;
        final showResult = _hasValidated;
        
        Color backgroundColor = Colors.white;
        Color borderColor = const Color(0xFFE5E7EB);
        Color iconColor = Colors.transparent;
        
        if (showResult) {
          if (isCorrect) {
            backgroundColor = const Color(0xFF10B981).withOpacity(0.1);
            borderColor = const Color(0xFF10B981);
            iconColor = const Color(0xFF10B981);
          } else if (isSelected && !isCorrect) {
            backgroundColor = const Color(0xFFEF4444).withOpacity(0.1);
            borderColor = const Color(0xFFEF4444);
            iconColor = const Color(0xFFEF4444);
          }
        } else if (isSelected) {
          backgroundColor = const Color(0xFF6366F1).withOpacity(0.1);
          borderColor = const Color(0xFF6366F1);
          iconColor = const Color(0xFF6366F1);
        }
        
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _selectAnswer(index),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  border: Border.all(color: borderColor, width: 2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: borderColor, width: 2),
                        color: iconColor == Colors.transparent ? Colors.white : iconColor,
                      ),
                      child: showResult
                          ? Icon(
                              isCorrect ? Icons.check : (isSelected ? Icons.close : null),
                              color: Colors.white,
                              size: 16,
                            )
                          : isSelected
                              ? Container(
                                  margin: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF6366F1),
                                  ),
                                )
                              : null,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        option,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: showResult && isCorrect
                              ? const Color(0xFF10B981)
                              : showResult && isSelected && !isCorrect
                                  ? const Color(0xFFEF4444)
                                  : const Color(0xFF1F2937),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildExplanation(Map<String, dynamic> question) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF6366F1).withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.lightbulb_outline,
            color: const Color(0xFF6366F1),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              question['explanation'],
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6366F1),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          if (_currentQuestionIndex > 0)
            Expanded(
              child: Container(
                height: 56,
                child: OutlinedButton(
                  onPressed: () {
                    _slideController.forward().then((_) {
                      setState(() {
                        _currentQuestionIndex--;
                        _hasValidated = false;
                      });
                      _slideController.reset();
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Previous',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          if (_currentQuestionIndex > 0) const SizedBox(width: 16),
          Expanded(
            child: Container(
              height: 56,
              child: ElevatedButton(
                onPressed: _userAnswers[_currentQuestionIndex] != null
                    ? (_hasValidated ? _nextQuestion : _validateAnswer)
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF6366F1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  _hasValidated
                      ? (_currentQuestionIndex < _questions.length - 1 ? 'Next' : 'Finish')
                      : 'Validate',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsScreen() {
    double percentage = (_score / _questions.length) * 100;
    
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildResultsHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    _buildScoreCard(percentage),
                    const SizedBox(height: 32),
                    _buildDetailedResults(),
                    const SizedBox(height: 32),
                    _buildActionButtonsResults(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
          ),
          const Text(
            'Results',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 48), // Balance the back button
        ],
      ),
    );
  }

  Widget _buildScoreCard(double percentage) {
    return Container(
      padding: const EdgeInsets.all(32),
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
      child: Column(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _getScoreColor().withOpacity(0.1),
              border: Border.all(
                color: _getScoreColor(),
                width: 4,
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Text(
                  '${percentage.toInt()}%',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: _getScoreColor(),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  child: Text(
                    'Score',
                    style: TextStyle(
                      fontSize: 12,
                      color: _getScoreColor(),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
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
            'You got $_score out of ${_questions.length} questions correct',
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailedResults() {
    return Container(
      padding: const EdgeInsets.all(24),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Question Review',
            style: TextStyle(
              fontSize: 20,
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
            
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isCorrect
                    ? const Color(0xFF10B981).withOpacity(0.05)
                    : const Color(0xFFEF4444).withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isCorrect ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCorrect ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                    ),
                    child: Icon(
                      isCorrect ? Icons.check : Icons.close,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Question ${index + 1}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          question['question'],
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                      ],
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

  Widget _buildActionButtonsResults() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 56,
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Back to Quizzes',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            height: 56,
            child: ElevatedButton(
              onPressed: _restartQuiz,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF6366F1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Restart Quiz',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
