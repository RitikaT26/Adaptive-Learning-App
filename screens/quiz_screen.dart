import 'package:flutter/material.dart';
import '../models/question.dart';
import '../services/ai_service.dart';

class QuizScreen extends StatefulWidget {
    @override
    _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
    int curind = 0;
    int score = 0;

    AIService aiser = AIService();

    List<Question> mathques = [
        //Question 1
        Question(
            ques: "What is the derivative of x^2?",
            opt: ["x","2x","x^2","2"],
            ans: "2x",
            topic: "Math",
            diff: "Easy",
        ),

        //Question 2
        Question(
            ques: "What is the approximate value of π?",
            opt: ["2.14","3.14","4.14","1.34"],
            ans: "3.14",
            topic: "Math",
            diff: "Easy",
        ),

        //Question 3
        Question(
            ques: "Solve: 2x + 3 = 7?",
            opt: ["1","2","3","4"],
            ans: "2",
            topic: "Math",
            diff: "Easy",
        ),

        //Question 4
        Question(
            ques: "What is the integral of 1/x?",
            opt: ["ln(x)","x","1/x^2","e^x"],
            ans: "ln(x)",
            topic: "Math",
            diff: "Medium",
        ),

        //Question 5
        Question(
            ques: "Eigen values are associated with?",
            opt: ["Matrices", "Vectors only", "Scalar only", "Graphs"],
            ans: "Matrices",
            topic: "Math",
            diff: "Hard",
        ),
    ];

    List<Question> csques = [
        //Question 1
        Question(
            ques: "What does CPU stand for?",
            opt: [
                "Central Processing Unit",
                "Computer Processing Unit",
                "Central Program Unit",
                "Control Processing Unit"
            ],
            ans: "Central Processing Unit",
            topic: "CS",
            diff: "Easy",
        ),

        //Question 2
        Question(
            ques: "Which language is used for Flutter?",
            opt: ["Java","Kotlin","Dart","Swift"],
            ans: "Dart",
            topic: "CS",
            diff: "Easy",
        ),

        //Question 3
        Question(
            ques: "Which data structure uses FIFO (First In First Out)?",
            opt: ["Stack", "Queue", "Tree", "Graph"],
            ans: "Queue",
            topic: "CS",
            diff: "Easy",
        ),

        //Question 4
        Question(
            ques: "What is the time complexity of binary search?",
            opt: ["O(n)", "O(log n)", "O(n log n)", "O(1)"],
            ans: "O(log n)",
            topic: "CS",
            diff: "Medium",
        ),

        //Question 5
        Question(
            ques: "Which layer handles routing in OSI?",
            opt: ["Transport", "Network", "Session", "Data Link"],
            ans: "Network",
            topic: "CS",
            diff: "Medium",
        ),
    ];

    List<Question> aptques = [
        //Question 1
        Question(
            ques: "Find the next number: 2, 4, 8, 16, ?",
            opt: ["18", "24", "32", "30"],
            ans: "32",
            topic: "Aptitude",
            diff: "Easy",
        ),

        //Question 2
        Question(
            ques: "If ALL = 36, then CAT = ?",
            opt: ["24", "27", "29", "30"],
            ans: "24",
            topic: "Aptitude",
            diff: "Medium",
        ),

        //Question 3
        Question(
            ques: "Pick the odd one out: ",
            opt: ["Apple", "Banana", "Carrot", "Mango"],
            ans: "Carrot",
            topic: "Aptitude",
            diff: "Easy",
        ),

        //Question 4
        Question(
            ques: "If 5 machines make 5 items in 5 minutes, time for 100 machines to make 100 items?",
            opt: ["5 minutes", "100 minutes", "20 minutes", "10 minutes"],
            ans: "5 minutes",
            topic: "Aptitude",
            diff: "Hard",
        ),
    ];

    List<Question> dsaques = [
        //Question 1
        Question(
            ques: "Which data structure uses LIFO?",
            opt: ["Queue", "Stack", "Array", "Tree"],
            ans: "Stack",
            topic: "DSA",
            diff: "Easy",
        ),

        //Question 2
        Question(
            ques: "What is the height of a balanced binary tree?",
            opt: ["O(n)", "O(log n)", "O(n log n)", "O(1)"],
            ans: "O(log n)",
            topic: "DSA",
            diff: "Medium",
        ),

        //Question 3
        Question(
            ques: "Which traversal is Root-Left-Right?",
            opt: ["Inorder", "Preorder", "Postorder", "Level Order"],
            ans: "Preorder",
            topic: "DSA",
            diff: "Medium",
        ),

        //Question 4
        Question(
            ques: "What is the best case time complexity of quick sort?",
            opt: ["O(n)", "O(log n)", "O(n log n)", "O(n^2)"],
            ans: "O(n log n)",
            topic: "DSA",
            diff: "Hard",
        ),
    ];

    List<Question> aimlques = [
        //Question 1
        Question(
            ques: "What does AI stand for?",
            opt: [
                "Artificial Intelligence",
                "Automated Intelligence",
                "Advanced Intelligence",
                "Algorithmic Intelligence"
            ],
            ans: "Artificial Intelligence",
            topic: "AI",
            diff: "Easy",
        ),

        //Question 2
        Question(
            ques: "What is a supervised learning algorithm?",
            opt: ["K-means", "Linear Regression", "PCA", "Apriori"],
            ans: "Linear Regression",
            topic: "AI",
            diff: "Medium",
        ),

        //Question 3
        Question(
            ques: "What is neural network inspired by?",
            opt: ["Brain", "CPU", "Cloud", "Data"],
            ans: "Brain",
            topic: "AI",
            diff: "Easy",
        ),

        //Question 4
        Question(
            ques: "What does overfitting mean?",
            opt: ["Model is too simple", "Model memorises data", "Model has less data", "Model has fast training"],
            ans: "Model memorises data",
            topic: "AI",
            diff: "Medium",
        ),
    ];

    List<Question> allques = [
        ...mathques, 
        ...csques, 
        ...aptques, 
        ...dsaques, 
        ...aimlques];

    List<Question> getQuestionsByDifficulty(String diff) {
        return allques.where((q) => q.diff == diff).toList();
    }

    List<Question> getQuestionsByTopic(String topic) {
        return allques.where((q) => q.topic == topic).toList();
    }

    void checkAnswer(String selected) async {
        if (selected == allques[curind].ans) {
            score += 10;
        }

        String explan = await aiService.getExplanation(ques[curind].ques);

        showDialog(
            context: context,
            builder: (_) => AlertDialog(
                title: Text("Explanation"),
                content: Text(explan),
                actions: [
                    TextButton(
                        onPressed: () {
                            Navigator.pop(context);
                            setState(() {
                                curind++;
                            });
                        },
                        child: Text("Next"),
                    )
                ],
            ),
        );
    }

    @override
    Widget build(BuildContext context) {
        if (curind >= allques.length) {
            return Scaffold(
                body: Center(child: Text("Final Score: $score"))
            );
        }

        var q = ques[curind];
        return Scaffold(
            appBar: AppBar(title: Text("Quiz")),
            body: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                    children: [
                        Text(q.ques, style: TextStyle(fontSize:20)),
                        SizedBox(height: 20),
                        ...q.opt.map((opt) => ElevatedButton(
                            onPressed: () => checkAnswer(opt),
                            child: Text(opt),
                        ))
                    ],
                ),
            ),
        );
    }
}