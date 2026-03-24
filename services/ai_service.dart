import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
    final String apikey = "AIzaSyDjVQSuIxAzULlGnpXDEPD6GVYZf_v2neA";

    Future<String> getExplanation(String ques) async {
        try {
            final resp = await http.post(
                Uri.parse("https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$apikey",
                ),
                headers: {
                    "Content-Type": "application/json",
                },
                body: jsonEncode({
                    "contents": [
                        {
                            "parts": [
                                {"text": "Explain simply: $ques"}
                            ]
                        }
                    ]
                }),
            );

            if (resp.statusCode==200) {
                final data = jsonDecode(resp.body);
                return data['candidates'][0]['content']['parts'][0]['text'];
            } else {
                return mockExplanation(ques);
            }
        } catch (e) {
            return mockExplanation(ques);
        }
    }
    String mockExplanation(String ques) {
        return "Step-by'Step thinking helps solve: $ques";
    }
}