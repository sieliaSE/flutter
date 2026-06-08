import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'hobby_page.dart';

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
      body: Container(
        //1.画面全体にきれいなグラデーションの背景を敷く
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors:[ Colors.blue, Colors.purple],  //青から紫へのグラデーション
            ),
        ),
        child:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //1.アイコン（flutterが用意してくれている積木
            //2.アイコンを白にして、うっすら影（シャドウ）をつける
            const Icon(
              Icons.account_circle,
              size: 110,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black26, //影の色
                  offset: Offset(0, 6),  //影の位置
                  blurRadius: 15,  //影のぼかし具合
                  ),  
              ],
            ),
            
            const SizedBox(height: 15,),

            //2.自分の名前
            //3.名前を白文字にして、文字の間隔を少し広げる
            const Text(
              'しえりあ',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,  //文字を白に
                letterSpacing: 2.0,  //文字の間隔をあけておしゃれに
                ),
            ),

            const SizedBox(height: 10,),

            //3.自己紹介文
            //4.自己紹介文を半透明の白い枠（カード風）で囲む
            Container(
              padding: const EdgeInsets.all(15),  //内側の隙間
              margin: const EdgeInsets.symmetric(horizontal: 30),  //画面左右からの隙間
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),  //背景を少し透けさせる
                borderRadius: BorderRadius.circular(15),  //角を丸くする
              ),
              child:  Text(
                'flutterを勉強中のIT学生です!アプリ開発をマスターします。',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                  height: 1.5,
                  ),
              ),
            ),
            
            const SizedBox(height: 30,),

            //画面遷移のボタン
            ElevatedButton.icon(
              onPressed: (){
                Navigator.push(context, 
                MaterialPageRoute(builder: (context) => const DetailPage()),
                );
              }, 
              icon: const Icon(Icons.arrow_forward),  //矢印のコード
              label: const Text('もっと詳しい情報をみる'),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.orange,
                padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              ),

              const SizedBox(height: 30,),

            ElevatedButton.icon(
                onPressed:(){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HobbyPage()),
                );
              } ,
              icon: const Icon(Icons.arrow_forward,),
              label: const Text('趣味のページへ'),
              style: ElevatedButton.styleFrom(
                foregroundColor:Colors.white,
                backgroundColor:Colors.green,
                padding: const EdgeInsets.symmetric(horizontal:20,vertical:12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              ),
            
            //4.いいねのカウント表示
            if(likeCount >=10)...[
              //もし１０以上の時は赤丸
              const Text(
                '🔥大人気プロフィール🔥',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.red,
                  fontWeight:FontWeight.bold ,
                  ),
              ),
            Text(
              'いいね！: $likeCount',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                ),
              ),
            ]else...[
              //１０未満の場合そのまま
              Text(
                'いいね！: $likeCount',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  ),
                ),
            ],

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
                        likeCount = likeCount + 1; //１増やす
                      });
                    },
                    child: const Text('+1'),
                  ),
                ],),
            ]
          ),
        ),
      ),
    );
  }
}