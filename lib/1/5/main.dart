import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return const MaterialApp(
      home:ProfilePage(),  //自己紹介ページを呼び出す
    );
  }
}

//自己紹介ページの設計図（動く画面）
class ProfilePage extends StatefulWidget{
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>{
  //①変化するデータを覚える箱（今回は「いいね」の数）
  int likeCount = 0;

  @override
  Widget build(BuildContext context){
    return Scaffold(
      //画面上部のバー（これがあると一気にアプリっぽくなる
      appBar:AppBar(
        title: const Text('マイプロフィール'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //1.アイコン（flutterが用意してくれている積木
            const Icon(Icons.account_circle,size: 100,color: Colors.yellow,),
            
            const SizedBox(height: 20,),

            //2.自分の名前
            const Text(
              'しえりあ',
              style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10,),

            //3.自己紹介文
            const Text(
              'flutterを勉強中のIT学生です!アプリ開発をマスターします。',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16,color: Colors.black),
            ),
            const SizedBox(height: 40,),

            //4.いいねのカウント表示
            Text(
              'いいね！: $likeCount',
              style: const TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),

              const SizedBox(height: 20),

              //5.ボタンを横に並べる（ROW）
              Row(
                mainAxisAlignment: MainAxisAlignment.center,  //横方向の真ん中に寄せる
                children: [
                  //減らすボタン
                  ElevatedButton(
                    onPressed: (){
                      setState((){
                        likeCount = likeCount - 1; //１減らす
                      });
                    },
                    child: const Text('-1'),
                  ),

                  const SizedBox(width: 20), //ボタンとボタンの間の隙間

                  //増やすボタン
                  ElevatedButton(
                    onPressed: (){
                      setState((){
                        likeCount = likeCount + 1; //１減らす
                      });
                    },
                    child: const Text('+1'),
                  ),
                ],),
            ]
          ),
        ),
      );
    ;
  }
}