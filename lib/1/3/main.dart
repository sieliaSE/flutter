import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp()); //1.アプリを起動する
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(       //2.アプリ全体のデザインの土台
      home: Scaffold(               //3.画面の基本レイアウト（骨組み）
        body: Center(               //4.真ん中に配置する
          //Columnを使って、文字を縦に並べる
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center, //真ん中に寄せるコード
            children: [
              Text('おはよう'),
              Text('こんにちは'),
              Text('こんばんは'),
              ElevatedButton(
                onPressed: (){}, //ボタンを押したときの動き（今は空っぽ）
                child: Text('ボタンです')),
            ],
          )
        ),
      ),
    );
  }
}