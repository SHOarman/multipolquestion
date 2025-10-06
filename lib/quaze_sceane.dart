import 'package:flutter/material.dart';
import 'package:quaze/model/datebase.dart';

class quaze_sceane extends StatefulWidget {
  const quaze_sceane({super.key});

  @override
  State<quaze_sceane> createState() => _quaze_sceaneState();
}

class _quaze_sceaneState extends State<quaze_sceane> {
  int Score = 0;
  int? seletIndex;
  int currentindex = 0;

  PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
            children: [
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const Text("Quiz App"),
                  Text("Score: $Score"),
                ],
              ),

              Expanded(
                child: PageView.builder(
                  controller: pageController,
                  itemCount: database.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentindex = index;
                      seletIndex = null;
                    });
                  },
                  itemBuilder: (context, index) {
                    int queazindex = index + 1;

                    return Column(
                      children: [
                     ///......queastion.......

                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            "Question $queazindex : ${database[index]["que"]}",
                            style:  TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),

                      //........option..............
                        Expanded(
                          child: ListView.builder(
                            itemCount: database[index]["opt"].length,
                            itemBuilder: (context, index2) {
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    seletIndex = index2;
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
                                  padding:  EdgeInsets.all(12),
                                  alignment: Alignment.center,

                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: seletIndex == index2 ? Colors.green : Colors.yellow,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      database[index]["opt"][index2],
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        /// Next Button
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: ElevatedButton(

                            //button selet

                            onPressed: seletIndex == null
                                ? null
                                : () {
                              setState(() {
                                if (database[currentindex]["ans"] == seletIndex) {
                                  Score++;
                                }
                              });


                              if (currentindex < database.length - 1) {
                                pageController.nextPage(
                                  duration:  Duration(milliseconds: 400),
                                  curve: Curves.easeIn,
                                );
                              } else {

                               //showDialog anss //............


                                showDialog(

                                  context: context,
                                  builder: (_) => AlertDialog(
                                    title: const Text("Quiz Finished!"),
                                    content: Text("Your Score: $Score"),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text("OK"),
                                      ),
                                    ],
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: seletIndex == null ? Colors.grey : Colors.blue,
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                            ),
                            child: const Text("Next"),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
            ),
        );
    }
}