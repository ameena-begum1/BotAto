import 'package:flutter/material.dart';
import 'package:my_bot/services/gemini_service.dart';

class BotPage extends StatefulWidget {
  const BotPage({super.key});

  @override
  State<BotPage> createState() => _BotPageState();
}

class _BotPageState extends State<BotPage> {
  bool _showWelcome = true;
  bool _loading = false;

  final List<Map<String, String>> _messages = [];
  final TextEditingController _controller = TextEditingController();

  Future<void> _submitPrompt() async {
    if (_controller.text.trim().isEmpty) return;

    final userText = _controller.text;

    setState(() {
      _showWelcome = false;
      _loading = true;
      _messages.add({"role": "user", "text": userText});
    });

    final aiResponse = await GeminiService.generateResponse(userText);

    setState(() {
      _messages.add({"role": "bot", "text": aiResponse});
      _loading = false;
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              if (_showWelcome) ...[
                const Spacer(),
                const Text(
                  "Hello Ameena 👋",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "How can I assist you today?",
                  style: TextStyle(
                      fontSize: 15, color: Colors.grey.shade600),
                ),
                const Spacer(),
              ] else ...[
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ..._messages.map((msg) {
                          final isUser = msg["role"] == "user";
                          return Align(
                            alignment: isUser
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 20),
                              padding: const EdgeInsets.all(12),
                              constraints:
                                  const BoxConstraints(maxWidth: 260),
                              decoration: BoxDecoration(
                                color: isUser
                                    ? Colors.black
                                    : Colors.grey.shade200,
                                borderRadius:
                                    BorderRadius.circular(12),
                              ),
                              child: Text(
                                msg["text"]!,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: isUser
                                      ? Colors.white
                                      : Colors.black,
                                ),
                              ),
                            ),
                          );
                        }),
                        if (_loading)
                          const Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.black,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 20),
              _buildInputField(),
              const SizedBox(height: 15),
              _buildSendButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(18),
      ),
      child: TextField(
        controller: _controller,
        maxLines: 4,
        decoration: InputDecoration(
          hintText:
              _showWelcome ? "What do you want to ask?" : "Ask something more...",
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(18),
        ),
      ),
    );
  }

  Widget _buildSendButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: _submitPrompt,
        child: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(Icons.arrow_forward,
              color: Colors.white),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:my_bot/services/gemini_service.dart';

// class BotPage extends StatefulWidget {
//   const BotPage({super.key});

//   @override
//   State<BotPage> createState() => _BotPageState();
// }

// class _BotPageState extends State<BotPage> {
//   bool _showWelcome = true;
//   bool _loading = false;

//   final List<Map<String, String>> _messages = [];
//   final TextEditingController _controller = TextEditingController();

//   void _submitPrompt() async {
//     if (_controller.text.trim().isEmpty) return;

//     final userText = _controller.text;

//     setState(() {
//       _showWelcome = false;
//       _loading = true;

//       // Store user message
//       _messages.add({"role": "user", "text": userText});
//     });

//     final aiResponse = await GeminiService.generateResponse(userText);

//     setState(() {
//       // Store bot response
//       _messages.add({"role": "bot", "text": aiResponse});

//       _loading = false;
//       _controller.clear();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: AnimatedSwitcher(
//           duration: const Duration(milliseconds: 500),
//           transitionBuilder: (child, animation) {
//             return SlideTransition(
//               position: Tween<Offset>(
//                 begin: const Offset(0, 0.1),
//                 end: Offset.zero,
//               ).animate(animation),
//               child: FadeTransition(opacity: animation, child: child),
//             );
//           },
//           child: _showWelcome ? _buildWelcomeUI() : _buildResponseUI(),
//         ),
//       ),
//     );
//   }

//   Widget _buildWelcomeUI() {
//     return Padding(
//       key: const ValueKey(1),
//       padding: const EdgeInsets.symmetric(horizontal: 28),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Text(
//             "Hello Ameena 👋",
//             style: TextStyle(
//               fontSize: 28,
//               fontWeight: FontWeight.w600,
//               letterSpacing: 0.5,
//             ),
//           ),

//           const SizedBox(height: 10),

//           Text(
//             "How can I assist you today?",
//             style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
//           ),

//           const SizedBox(height: 50),

//           _buildInputField(hint: "What do you want to ask?"),

//           const SizedBox(height: 25),

//           _buildSendButton(),
//         ],
//       ),
//     );
//   }

//   Widget _buildResponseUI() {
//     return Padding(
//       key: const ValueKey(2),
//       padding: const EdgeInsets.all(24),
//       child: Column(
//         children: [
//           Expanded(
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade50,
//                 borderRadius: BorderRadius.circular(18),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.shade200,
//                     blurRadius: 15,
//                     spreadRadius: 1,
//                   ),
//                 ],
//               ),
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// Show all messages (user + bot)
//                     ..._messages.map((msg) {
//                       final isUser = msg["role"] == "user";

//                       return Align(
//                         alignment:
//                             isUser
//                                 ? Alignment.centerRight
//                                 : Alignment.centerLeft,
//                         child: Container(
//                           margin: const EdgeInsets.only(bottom: 20),
//                           padding: const EdgeInsets.all(12),
//                           constraints: const BoxConstraints(maxWidth: 260),
//                           decoration: BoxDecoration(
//                             color: isUser ? Colors.black : Colors.grey.shade200,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Text(
//                             msg["text"]!,
//                             style: TextStyle(
//                               fontSize: 16,
//                               height: 1.6,
//                               color:
//                                   isUser
//                                       ? Colors.white
//                                       : const Color(0xFF111111),
//                             ),
//                           ),
//                         ),
//                       );
//                     }),

//                     /// Loader below messages
//                     if (_loading)
//                       const Padding(
//                         padding: EdgeInsets.only(top: 10),
//                         child: CircularProgressIndicator(
//                           strokeWidth: 2,
//                           color: Colors.black,
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//           ),

//           const SizedBox(height: 30),

//           _buildInputField(hint: "Ask something more..."),

//           const SizedBox(height: 20),

//           _buildSendButton(),
//         ],
//       ),
//     );
//   }

//   Widget _buildInputField({required String hint}) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: TextField(
//         controller: _controller,
//         maxLines: 4,
//         decoration: InputDecoration(
//           hintText: hint,
//           hintStyle: TextStyle(color: Colors.grey.shade500),
//           border: InputBorder.none,
//           contentPadding: const EdgeInsets.all(18),
//         ),
//       ),
//     );
//   }

//   Widget _buildSendButton() {
//     return Align(
//       alignment: Alignment.centerRight,
//       child: GestureDetector(
//         onTap: _submitPrompt,
//         child: Container(
//           height: 50,
//           width: 50,
//           decoration: BoxDecoration(
//             color: Colors.black,
//             borderRadius: BorderRadius.circular(15),
//             boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 10)],
//           ),
//           child: const Icon(Icons.arrow_forward, color: Colors.white, size: 22),
//         ),
//       ),
//     );
//   }
// }
