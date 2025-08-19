import 'package:flutter/material.dart';

class QuestionSummary extends StatelessWidget {
  const QuestionSummary(this.summaryData, {super.key});

  final List<Map<String, Object>> summaryData;

  @override
  Widget build(context) {
    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(
                  padding: EdgeInsets.all(12),
                  margin: EdgeInsets.symmetric(horizontal: 8),

                  decoration: ShapeDecoration(
                    color:
                        data['user_answer'] == data['correct_answer'].toString()
                        ? const Color.fromARGB(255, 27, 139, 173)
                        : const Color.fromARGB(200, 235, 66, 224),
                    shape: CircleBorder(
                      side: BorderSide(
                        color:
                            data['user_answer'] ==
                                data['correct_answer'].toString()
                            ? const Color.fromARGB(255, 27, 139, 173)
                            : const Color.fromARGB(200, 235, 66, 224),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Text(
                    ((data['question_index'] as int) + 1).toString(),
                    style: TextStyle(fontSize: 16),
                  ),
                ),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['question'].toString(),
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 5),
                      Text(
                        data['user_answer'].toString(),
                        style: TextStyle(
                          color: const Color.fromARGB(255, 140, 80, 229),
                        ),
                      ),
                      Text(
                        data['correct_answer'].toString(),
                        style: TextStyle(
                          color: const Color.fromARGB(255, 27, 139, 173),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
