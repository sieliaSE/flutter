import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext conetext){
    return const MaterialApp(
      home: CounterPage(), //動く画面（CounterPage）を呼び出す
    );
  }
}

//ここからが「動く画面(stategfulwidget)」
class CounterPage extends StatefulWidget{
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage>{
  //1.変化するデータを保存する変数（数字）
  int count = 0;

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('ボタンを押した回数', style: TextStyle(fontSize:20)),

            //2.画面に変数（count）の数字を表示する
            Text('$count',style: const TextStyle(fontSize:80, fontWeight:FontWeight.bold)),

            const SizedBox(height:20), //少し隙間を開ける積み木

            ElevatedButton(
              onPressed: (){
                //3.ボタンを押したときの処理
                setState(() {
                  count = count + 5; //数字を5増やす
                });
              },
              child: const Text('増やす', style:TextStyle(fontSize:20)),
              ),
            
            ElevatedButton(
              onPressed: (){
                setState(() {
                  count = count - 5;
                });
              },
              child: const Text('減らす',style: TextStyle(fontSize: 20),
              ),
              ),
          ],
          ),
          ),
    );
  }
}