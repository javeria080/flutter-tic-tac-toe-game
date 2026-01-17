import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatelessWidget {
  const TicTacToeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0E21),
        primaryColor: Colors.purpleAccent,
      ),
      home: const SetupScreen(),
    );
  }
}

// --- SCREEN 1: SETUP SCREEN ---
class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final TextEditingController p1 = TextEditingController(text: "Player 1");
  final TextEditingController p2 = TextEditingController(text: "Player 2");

  final List<Map<String, String>> devs = [
    {"name": "Areeshah", "img": "assets/areeshah.png"},
    {"name": "Malaikah", "img": "assets/malaikah.png"},
    {"name": "Zainab", "img": "assets/zainab.png"},
    {"name": "Zumer", "img": "assets/zumer.png"},
    {"name": "Javeria", "img": "assets/javeria.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Main Heading
              const Text("Tic-Tac-Toe", 
                style: TextStyle(fontSize: 45, fontWeight: FontWeight.bold, color: Colors.purpleAccent, letterSpacing: 2)),
              // NEW Sub-heading
              const Text("A Wonderful Gaming Experience", 
                style: TextStyle(fontSize: 16, color: Colors.white54, fontStyle: FontStyle.italic)),
              
              const SizedBox(height: 40),
              
              // Input Fields
              TextField(controller: p1, decoration: const InputDecoration(labelText: "Player 1 (X)", border: OutlineInputBorder())),
              const SizedBox(height: 15),
              TextField(controller: p2, decoration: const InputDecoration(labelText: "Player 2 (O)", border: OutlineInputBorder())),
              
              const SizedBox(height: 30),
              
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purpleAccent, 
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
                ),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => SelectionScreen(p1: p1.text, p2: p2.text))),
                child: const Text("GO TO SELECTION", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),

              const SizedBox(height: 50),
              
              const Text("Developed By", style: TextStyle(color: Colors.white54, fontSize: 16)),
              const SizedBox(height: 20),
              
              // Developers Centered List
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center, // Horizontal centering
                  spacing: 15, // Space between photos
                  runSpacing: 20, // Space if they wrap to next line
                  children: devs.map((dev) => _devProfile(dev["name"]!, dev["img"]!)).toList(),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _devProfile(String name, String imgPath) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 35,
          backgroundColor: Colors.purpleAccent,
          child: CircleAvatar(
            radius: 32,
            backgroundImage: AssetImage(imgPath),
            backgroundColor: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 8),
        Text(name, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white70)),
      ],
    );
  }
}

// --- SCREEN 2: SELECTION SCREEN ---
class SelectionScreen extends StatefulWidget {
  final String p1, p2;
  const SelectionScreen({super.key, required this.p1, required this.p2});

  @override
  State<SelectionScreen> createState() => _SelectionScreenState();
}

class _SelectionScreenState extends State<SelectionScreen> {
  int _selectedSize = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Grid Size"), centerTitle: true, backgroundColor: Colors.transparent),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Choose Grid Layout", style: TextStyle(fontSize: 20, color: Colors.white70)),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [2, 3, 4].map((size) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: _gridOption(size),
              )).toList(),
            ),
            const SizedBox(height: 60),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 20),
                shape: const StadiumBorder()
              ),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => GameScreen(p1: widget.p1, p2: widget.p2, gridSize: _selectedSize))),
              child: const Text("START GAME", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _gridOption(int size) {
    bool isSelected = _selectedSize == size;
    return GestureDetector(
      onTap: () => setState(() => _selectedSize = size),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
        decoration: BoxDecoration(
          color: isSelected ? Colors.purpleAccent : Colors.white10,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: isSelected ? Colors.white : Colors.white24, width: 2),
        ),
        child: Text("${size}x$size", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : Colors.grey)),
      ),
    );
  }
}

// --- SCREEN 3: GAME SCREEN ---
class GameScreen extends StatefulWidget {
  final String p1, p2;
  final int gridSize;
  const GameScreen({super.key, required this.p1, required this.p2, required this.gridSize});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  late List<String> board;
  bool isP1Turn = true;
  String? winner;
  int p1Score = 0;
  int p2Score = 0;
  late AnimationController _winAnim;
  late AnimationController _shakeAnim;

  @override
  void initState() {
    super.initState();
    _winAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 500), lowerBound: 0.9, upperBound: 1.1)..repeat(reverse: true);
    _shakeAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 100));
    _resetBoard();
  }

  void _resetBoard() {
    setState(() {
      board = List.filled(widget.gridSize * widget.gridSize, "");
      winner = null;
      isP1Turn = true;
    });
    _shakeAnim.stop();
  }

  void _handleTap(int index) {
    if (board[index] != "" || winner != null) return;
    setState(() {
      board[index] = isP1Turn ? "X" : "O";
      if (_checkWinner()) {
        winner = isP1Turn ? widget.p1 : widget.p2;
        if (isP1Turn) {
          p1Score++;
        } else {
          p2Score++;
        }
        _shakeAnim.repeat(reverse: true);
      } else if (!board.contains("")) {
        winner = "Draw";
      } else {
        isP1Turn = !isP1Turn;
      }
    });
  }

  bool _checkWinner() {
    int s = widget.gridSize;
    for (int i = 0; i < s; i++) {
      if (board[i * s] != "" && List.generate(s, (j) => board[i * s + j]).every((v) => v == board[i * s])) return true;
      if (board[i] != "" && List.generate(s, (j) => board[i + j * s]).every((v) => v == board[i])) return true;
    }
    if (board[0] != "" && List.generate(s, (i) => board[i * (s + 1)]).every((v) => v == board[0])) return true;
    if (board[s - 1] != "" && List.generate(s, (i) => board[(i + 1) * (s - 1)]).every((v) => v == board[s - 1])) return true;
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildPlayerCard(widget.p1, "X", p1Score, isP1Turn, winner == widget.p1, winner != null && winner != widget.p1 && winner != "Draw"),
                _buildPlayerCard(widget.p2, "O", p2Score, !isP1Turn, winner == widget.p2, winner != null && winner != widget.p2 && winner != "Draw"),
              ],
            ),
            const SizedBox(height: 20),
            Text(winner != null ? (winner == "Draw" ? "🤝 Draw!" : "🎉 $winner Wins!") : "${isP1Turn ? widget.p1 : widget.p2}'s Turn",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.cyanAccent)),
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: GridView.builder(
                    padding: const EdgeInsets.all(25),
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: widget.gridSize, crossAxisSpacing: 12, mainAxisSpacing: 12),
                    itemCount: board.length,
                    itemBuilder: (context, i) => _buildTile(i),
                  ),
                ),
              ),
            ),
            if (winner != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: ElevatedButton.icon(
                  onPressed: _resetBoard, 
                  icon: const Icon(Icons.refresh), 
                  label: const Text("NEXT ROUND"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.purpleAccent, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerCard(String name, String sym, int score, bool active, bool isWin, bool isLoss) {
    return AnimatedBuilder(
      animation: _shakeAnim,
      builder: (context, child) {
        double shake = isLoss ? (math.sin(_shakeAnim.value * math.pi * 20) * 5) : 0;
        return Transform.translate(
          offset: Offset(shake, 0),
          child: ScaleTransition(
            scale: isWin ? _winAnim : const AlwaysStoppedAnimation(1.0),
            child: Container(
              width: 140,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: active ? Colors.purpleAccent.withOpacity(0.2) : Colors.white10,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: active ? Colors.purpleAccent : Colors.white24, width: 2),
              ),
              child: Column(
                children: [
                  Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
                  Text(sym, style: TextStyle(fontSize: 28, color: sym == "X" ? Colors.purpleAccent : Colors.cyanAccent)),
                  Text("Score: $score", style: const TextStyle(fontSize: 14, color: Colors.white70)),
                ],
              ),
            ),
          ),
        );
      }
    );
  }

  Widget _buildTile(int i) {
    return GestureDetector(
      onTap: () => _handleTap(i),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1D1E33),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: board[i] == "" ? Colors.white10 : Colors.purpleAccent),
        ),
        child: Center(
          child: Text(board[i], style: TextStyle(fontSize: widget.gridSize == 4 ? 30 : 45, fontWeight: FontWeight.bold, color: board[i] == "X" ? Colors.purpleAccent : Colors.cyanAccent)),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _winAnim.dispose();
    _shakeAnim.dispose();
    super.dispose();
  }
}