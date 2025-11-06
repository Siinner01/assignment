import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenC extends StatefulWidget {
  const ScreenC({super.key});

  @override
  State<ScreenC> createState() => _ScreenCState();
}

class _ScreenCState extends State<ScreenC> {
  final TextEditingController _phraseController = TextEditingController();
  final TextEditingController _hashtagsController = TextEditingController();

  @override
  void dispose() {
    _phraseController.dispose();
    _hashtagsController.dispose();
    super.dispose();
  }

  void _submit() {
    final phrase = _phraseController.text;
    final hashtags = _hashtagsController.text;
    context.go('/b', extra: {'phrase': phrase, 'hashtags': hashtags});
  }

  void _updateHashtags(String text) {
    final RegExp hashtagRegex = RegExp(r'#\w+');
    final Set<String> hashtags = hashtagRegex
        .allMatches(text)
        .map((match) => match.group(0)!)
        .toSet();
    _hashtagsController.text = hashtags.join(' ');
  }

  List<TextSpan> _buildTextSpans(String text) {
    final List<TextSpan> spans = [];
    final RegExp hashtagRegex = RegExp(r'#\w+');
    int lastIndex = 0;

    for (final match in hashtagRegex.allMatches(text)) {
      if (match.start > lastIndex) {
        spans.add(TextSpan(text: text.substring(lastIndex, match.start)));
      }
      spans.add(
        TextSpan(
          text: match.group(0),
          style: const TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
      lastIndex = match.end;
    }

    if (lastIndex < text.length) {
      spans.add(TextSpan(text: text.substring(lastIndex)));
    }

    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen C')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('This is Screen C'),
            const SizedBox(height: 20),
            Stack(
              children: [
                RichText(
                  text: TextSpan(
                    children: _buildTextSpans(_phraseController.text),
                    style: const TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ),
                TextField(
                  controller: _phraseController,
                  decoration: const InputDecoration(
                    labelText: 'Phrase',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {});
                    _updateHashtags(value);
                  },
                  style: const TextStyle(
                    color: Colors.transparent,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Stack(
              children: [
                RichText(
                  text: TextSpan(
                    children: _buildTextSpans(_hashtagsController.text),
                    style: const TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ),
                TextField(
                  controller: _hashtagsController,
                  decoration: const InputDecoration(
                    labelText: 'Hashtags',
                    border: OutlineInputBorder(),
                  ),
                  style: const TextStyle(
                    color: Colors.transparent,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submit, child: const Text('Submit')),
          ],
        ),
      ),
    );
  }
}
