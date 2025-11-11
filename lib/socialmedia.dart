import 'package:flutter/material.dart';
import 'package:social_media_clone/model/userdata.dart';
import 'package:social_media_clone/views/friendlist.dart';
import 'package:social_media_clone/views/infoheader.dart';
import 'package:social_media_clone/views/mainheader.dart';
import 'package:social_media_clone/views/postlist.dart';

class Socialmedia extends StatefulWidget {
  const Socialmedia({super.key});

  @override
  State<Socialmedia> createState() => _SocialmediaState();
}

class _SocialmediaState extends State<Socialmedia> {
  UserData userData = UserData();

  final followTxtStyle = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          'Canedo',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
      ),
      body: CustomScrollView(
        slivers: [
          // Profile section at the top
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Mainheader(userData: userData),
                  Infoheader(userData: userData),
                  Friendlist(userData: userData),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text('Posts', style: followTxtStyle),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),

          // Posts list
          SliverToBoxAdapter(child: Postlist(userdata: userData)),
        ],
      ),
    );
  }
}
