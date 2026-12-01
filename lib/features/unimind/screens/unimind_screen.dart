
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class UniMindScreen extends StatefulWidget {
  const UniMindScreen({super.key});

  @override
  State<UniMindScreen> createState() => _UniMindScreenState();
}

class _UniMindScreenState extends State<UniMindScreen> {
  final TextEditingController _messageController =
      TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();

  final List<Map<String, dynamic>> _messages = [];

  final List<String> _history = [];

  bool _isListening = false;
  bool _speechAvailable = false;
  bool _isSpeaking = false;

  bool get _isArabic =>
      Localizations.localeOf(context).languageCode == 'ar';

  String t(String ar, String en) => _isArabic ? ar : en;

  @override
  void initState() {
    super.initState();
    _initializeVoice();
  }

  Future<void> _initializeVoice() async {
    try {
      _speechAvailable = await _speech.initialize();
      await _tts.setLanguage(_isArabic ? 'ar-EG' : 'en-US');
      await _tts.setSpeechRate(0.48);

      if (mounted) setState(() {});
    } catch (_) {
      // Voice features remain unavailable if setup fails.
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _speech.stop();
    _tts.stop();
    super.dispose();
  }

  void _newChat() {
    setState(() {
      if (_messages.isNotEmpty) {
        _history.insert(
          0,
          _messages.first['text'] as String,
        );
      }
      _messages.clear();
    });
  }

  void _sendMessage([String? suggestedMessage]) {
    final text = (suggestedMessage ?? _messageController.text).trim();

    if (text.isEmpty) return;

    setState(() {
      _messages.add({
        'text': text,
        'isUser': true,
      });

      _messages.add({
        'text': t(
          'أنا جاهز أساعدك! لكن المساعد لم يتم ربطه بخدمة الذكاء الاصطناعي ومصادر الجامعة بعد. لذلك لا أستطيع تأكيد مواعيد أو رسوم أو لوائح جامعية حاليًا. سيتم تفعيل الإجابات الذكية بعد ربط النظام.',
          'I am ready to help! However, the AI service and university data have not been connected yet. I cannot confirm university dates, fees, or regulations at this stage. Smart answers will be enabled after integration.',
        ),
        'isUser': false,
      });

      _messageController.clear();
    });

    _scrollToBottom();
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

  Future<void> _toggleListening() async {
    if (!_speechAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            t(
              'التعرف على الصوت غير متاح حاليًا. تحقق من صلاحية الميكروفون.',
              'Speech recognition is unavailable. Check microphone permission.',
            ),
          ),
        ),
      );
      return;
    }

    if (_isListening) {
      await _speech.stop();
      setState(() => _isListening = false);
      return;
    }

    await _tts.stop();

    setState(() => _isListening = true);

    await _speech.listen(
      localeId: _isArabic ? 'ar_EG' : 'en_US',
      onResult: (result) {
        setState(() {
          _messageController.text = result.recognizedWords;
          _messageController.selection =
              TextSelection.fromPosition(
            TextPosition(
              offset: _messageController.text.length,
            ),
          );
        });
      },
    );
  }

  Future<void> _speak(String text) async {
    if (_isSpeaking) {
      await _tts.stop();
      setState(() => _isSpeaking = false);
      return;
    }

    setState(() => _isSpeaking = true);

    await _tts.setLanguage(_isArabic ? 'ar-EG' : 'en-US');
    await _tts.speak(text);

    await _tts.awaitSpeakCompletion(true);

    if (mounted) {
      setState(() => _isSpeaking = false);
    }
  }

  void _showHistory() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        final searchController = TextEditingController();
        List<String> filtered = List.from(_history);

        return StatefulBuilder(
          builder: (context, updateSheet) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            t('سجل المحادثات', 'Chat History'),
                            style: Theme.of(context)
                                .textTheme.titleLarge,
                          ),
                          IconButton(
                            onPressed: () =>
                                Navigator.pop(sheetContext),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: t(
                            'ابحث في المحادثات',
                            'Search conversations',
                          ),
                          prefixIcon: const Icon(Icons.search),
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: (value) {
                          updateSheet(() {
                            filtered = _history
                                .where((item) => item
                                    .toLowerCase()
                                    .contains(value.toLowerCase()))
                                .toList();
                          });
                        },
                      ),
                      const SizedBox(height: 14),
                      Expanded(
                        child: filtered.isEmpty
                            ? Center(
                                child: Text(
                                  t(
                                    'لا توجد محادثات محفوظة',
                                    'No saved conversations',
                                  ),
                                ),
                              )
                            : ListView.builder(
                                itemCount: filtered.length,
                                itemBuilder: (_, index) => ListTile(
                                  leading: const Icon(
                                    Icons.chat_bubble_outline,
                                  ),
                                  title: Text(
                                    filtered[index],
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final suggestions = [
      (
        t('اشرح لي مادة دراسية', 'Explain a subject'),
        Icons.menu_book_outlined,
      ),
      (
        t('مواعيد الامتحانات', 'Exam schedules'),
        Icons.calendar_month_outlined,
      ),
      (
        t('الخدمات الجامعية', 'University services'),
        Icons.grid_view_rounded,
      ),
      (
        t('أماكن داخل الجامعة', 'Campus locations'),
        Icons.location_on_outlined,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.auto_awesome,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            const Text('UniMind'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: t('محادثة جديدة', 'New chat'),
            onPressed: _newChat,
            icon: const Icon(Icons.add_comment_outlined),
          ),
          IconButton(
            tooltip: t('السجل', 'History'),
            onPressed: _showHistory,
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? _buildWelcome(theme, suggestions)
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[index];
                      final isUser = message['isUser'] as bool;
                      final text = message['text'] as String;

                      return Align(
                        alignment: isUser
                            ? AlignmentDirectional.centerEnd
                            : AlignmentDirectional.centerStart,
                        child: Container(
                          constraints: BoxConstraints(
                            maxWidth:
                                MediaQuery.of(context).size.width * 0.84,
                          ),
                          margin: const EdgeInsets.only(bottom: 14),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isUser
                                ? theme.colorScheme.primary
                                : theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                text,
                                style: TextStyle(
                                  color: isUser
                                      ? theme.colorScheme.onPrimary
                                      : theme.colorScheme.onSurface,
                                ),
                              ),
                              if (!isUser)
                                Align(
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: IconButton(
                                    onPressed: () => _speak(text),
                                    icon: const Icon(
                                      Icons.volume_up_outlined,
                                      size: 20,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          _buildMessageInput(theme),
        ],
      ),
    );
  }

  Widget _buildWelcome(
    ThemeData theme,
    List<(String, IconData)> suggestions,
  ) {
    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const SizedBox(height: 28),
        Center(
          child: Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.auto_awesome,
              size: 38,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          t('أهلًا بك في UniMind', 'Welcome to UniMind'),
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          t(
            'مساعدك الجامعي للدراسة والخدمات ومعلومات الحرم الجامعي.',
            'Your university assistant for studying, services and campus information.',
          ),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 30),
        Text(
          t('كيف أقدر أساعدك؟', 'How can I help you?'),
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...suggestions.map((item) {
          return Card(
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: Icon(
                item.$2,
                color: theme.colorScheme.primary,
              ),
              title: Text(item.$1),
              trailing: const Icon(Icons.arrow_forward_ios, size: 15),
              onTap: () => _sendMessage(item.$1),
            ),
          );
        }),
        const SizedBox(height: 10),
        Text(
          t(
            'تنبيه: المعلومات الجامعية الرسمية ستظهر بعد ربط مصادر الجامعة.',
            'Note: Official university information will be available after connecting university sources.',
          ),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildMessageInput(ThemeData theme) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(
              color: theme.dividerColor.withValues(alpha: 0.3),
            ),
          ),
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: _toggleListening,
              color: _isListening
                  ? theme.colorScheme.error
                  : theme.colorScheme.primary,
              icon: Icon(
                _isListening ? Icons.mic : Icons.mic_none,
              ),
            ),
            Expanded(
              child: TextField(
                controller: _messageController,
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
                decoration: InputDecoration(
                  hintText: t(
                    'اكتب سؤالك هنا...',
                    'Ask UniMind anything...',
                  ),
                  filled: true,
                  fillColor:
                      theme.colorScheme.surfaceContainerHighest,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(22),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              onPressed: () => _sendMessage(),
              icon: const Icon(Icons.send_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
