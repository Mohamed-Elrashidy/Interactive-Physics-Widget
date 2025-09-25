import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool isRedAccepted = false;
  bool isBlueAccepted = false;
  bool isGreenAccepted = false;
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.arrow_back_ios, size: 20),
                  ),

                  Text(
                    "Physical Playground",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Container(width: 20),
                ],
              ),
              SizedBox(height: 250),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Draggable<Color>(
                      data: Colors.red,
                      childWhenDragging: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.red.withOpacity(0.5),
                      ),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.red,
                      ),
                      feedback: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.red,
                      ),
                    ),
                    Draggable<Color>(
                      data: Colors.blue,
                      childWhenDragging: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.blue.withOpacity(0.5),
                      ),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.blue,
                      ),
                      feedback: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.blue,
                      ),
                    ),
                    Draggable<Color>(
                      data: Colors.green,
                      childWhenDragging: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.green.withOpacity(0.5),
                      ),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.green,
                      ),
                      feedback: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DragTarget<Color>(
                      onWillAcceptWithDetails: (details) {
                        print("is red accepted ${details.data == Colors.red}");
                        return isRedAccepted = details.data == Colors.red;
                      },
                      onAcceptWithDetails: (details) {
                        print("accepted ${details.data}");
                        setState(() {});
                      },
                      onLeave: (data) {
                        isRedAccepted = false;
                        setState(() {});
                      },

                      builder: (context, candidateData, rejectedData) {
                        return Container(
                          height: 100,
                          width: 100,
                          child:
                              (isRedAccepted)
                                  ? Icon(
                                    Icons.check,
                                    size: 70,
                                    color: Colors.white,
                                  )
                                  : Container(),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red, width: 2),
                            color: Colors.red.withOpacity(
                              isRedAccepted ? 1 : 0.5,
                            ),
                          ),
                        );
                      },
                    ),
                    DragTarget<Color>(
                      onWillAcceptWithDetails: (details) {
                        return isBlueAccepted = details.data == Colors.blue;
                      },
                      onAcceptWithDetails: (details) {
                        print("accepted ${details.data}");
                        setState(() {});
                      },
                      onLeave: (data) {
                        isBlueAccepted = false;
                        setState(() {});
                      },

                      builder: (context, candidateData, rejectedData) {
                        return Container(
                          height: 100,
                          width: 100,
                          child:
                              (isBlueAccepted)
                                  ? Icon(
                                    Icons.check,
                                    size: 70,
                                    color: Colors.white,
                                  )
                                  : Container(),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.blue, width: 2),
                            color: Colors.blue.withOpacity(
                              isBlueAccepted ? 1 : 0.5,
                            ),
                          ),
                        );
                      },
                    ),
                    DragTarget<Color>(
                      onWillAcceptWithDetails: (details) {
                        print("is red accepted ${details.data == Colors.red}");
                        return isGreenAccepted = details.data == Colors.green;
                      },
                      onAcceptWithDetails: (details) {
                        print("accepted ${details.data}");
                        setState(() {});
                      },
                      onLeave: (data) {
                        isGreenAccepted = false;
                        setState(() {});
                      },
                      onMove: (details) {},

                      builder: (context, candidateData, rejectedData) {
                        return Container(
                          height: 100,
                          width: 100,
                          child:
                              (isGreenAccepted)
                                  ? Icon(
                                    Icons.check,
                                    size: 70,
                                    color: Colors.white,
                                  )
                                  : Container(),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.green, width: 2),
                            color: Colors.green.withOpacity(
                              isGreenAccepted ? 1 : 0.5,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 200),
            ],
          ),
        ),
      ),
    );
  }
}
