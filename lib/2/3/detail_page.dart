import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget{
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('詳細プロフィール'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school, size: 80,color: Colors.blue,), //学校のアイコン（flutterが元から用意している
            const SizedBox(height: 20,),
            const Text(
              '所属：情報システム化\nITエンジニアになる！', //(\n)は改行の意味
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40,),

            //前の画面に戻るボタン
            ElevatedButton(
              onPressed: (){
                Navigator.pop(context);  //今の画面を閉じて、１つ前の画面に戻るコード
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.grey,  //落ち着いたグレー
              ),
              child: const Text('戻る'),
              ),
          ],
        ),
      ),
    );
  }
}