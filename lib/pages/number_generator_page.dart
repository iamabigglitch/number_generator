import 'dart:math';
import 'package:material_ui/material_ui.dart';

class MyNumber extends StatefulWidget {
  const MyNumber({super.key});

  @override
  State<MyNumber> createState() => _MyNumberState();
}

class _MyNumberState extends State<MyNumber> {
  final Random random = Random();
  int number1 = 0 ;
  int number2 = 0;
  int correct = 0 ;
  int incorrect = 0;
  int rounds = 0;
  final int totalRounds = 10;
  bool gameOver = false;

  @override
  void initState(){
    super.initState();
    generateNumbers();
  }
  void generateNumbers(){
    number1= random.nextInt(100)+1;
    number2= random.nextInt(100)+1;
    while(number1==number2){
      number2 = random.nextInt(100)+1;
    }
  }
  void checkAnswer(int selectedNumber){
    if(gameOver) return;
    setState(() {
      if(selectedNumber > ( selectedNumber == number1 ? number2 : number1)){
        correct++;
      }else{
        incorrect ++;
      }
      rounds ++;
      if(rounds == totalRounds){
        gameOver = true;

      }else{
        generateNumbers();
      }
    });
  }
  void resetGame(){
    setState((){
      correct = 0 ;
      incorrect = 0;
      rounds = 0;
      gameOver = false;
      generateNumbers();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar : AppBar(
        title:const Text("Number Generator"),
        centerTitle:true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
            mainAxisAlignment : MainAxisAlignment.center,
            children: [
              Text(
                  "Round ${rounds + (gameOver?0:1)}/$totalRounds",
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  )
              ),
              const SizedBox(height:30),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height:150,
                      child: ElevatedButton(
                        onPressed: gameOver?null : ()=>checkAnswer(number1),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange[200],
                          foregroundColor: Colors.black,
                          shape:RoundedRectangleBorder(
                              borderRadius: .circular(5)
                          ),
                        ),
                        child: Text(
                          "$number1",
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                    ),

                  ),
                  const SizedBox(width: 15),

                  Expanded(
                    child: SizedBox(
                      height: 150,
                      child: ElevatedButton(
                        onPressed: gameOver
                            ? null
                            : () => checkAnswer(number2),

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange[200],
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),

                        child: Text(
                          "$number2",
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height:50),
              const Text(
                "Result",
                style:TextStyle(
                  fontSize:24,
                  fontWeight:.bold,
                ),
              ),
              const SizedBox(height: 20),

              Text(
                "Correct: $correct",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.green[900],
                ),
              ),
              const SizedBox(height: 10),

              Text(
                "Incorrect: $incorrect",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.red[900],
                ),
              ),
              const SizedBox(height: 30),

              // Final game result
              if (gameOver) ...[

                Text(
                  correct > 5 ? "You Won!" : "You Lost!",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: correct > 5
                        ? Colors.green[900]
                        : Colors.red[900],
                  ),
                ),
                const SizedBox(height: 20),
              ],
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: resetGame,
                  child: const Text(
                    "Reset",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ]
        ),
      ),
    ) ;
  }
}