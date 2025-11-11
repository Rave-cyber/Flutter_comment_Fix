import 'package:flutter/material.dart';
import 'package:social_media_clone/model/usercomment.dart';
import 'package:social_media_clone/model/userpost.dart';
import 'package:social_media_clone/model/userdata.dart';

class ProfileView extends StatefulWidget {
  final UserPost userPost;
  const ProfileView({super.key, required this.userPost});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  UserData userData = UserData();
  bool showCommentBox = false;
  final TextEditingController commentController = TextEditingController();
  List<UserComment> tempComments = [];

  final nametxtstyle = const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  final boldTxtStyle1 = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  @override
  void initState() {
    super.initState();
    tempComments = [...userData.commentList]; // start with static comments
  }

  Widget commentLine(UserComment comment) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CircleAvatar(
        radius: 20,
        backgroundImage: AssetImage(comment.commenterImg),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(comment.commenterName, style: boldTxtStyle1),
              const SizedBox(height: 5),
              Text(comment.commenterContent),
              const SizedBox(height: 5),
              Text(
                comment.commenterTime,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    ],
  );

  void addComment(String content) {
    if (content.trim().isEmpty) return;

    setState(() {
      tempComments.add(
        UserComment(
          commenterImg:
              'assets/Raven_Profile.jpeg', // can use current user image
          commenterName: 'You',
          commenterContent: content,
          commenterTime: 'Just now',
        ),
      );
      commentController.clear();
      showCommentBox = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.grey),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Post header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(width: 10),
              CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage(widget.userPost.userimg),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.userPost.username, style: nametxtstyle),
                  Row(
                    children: [
                      Text(widget.userPost.time),
                      const SizedBox(width: 5),
                      const Icon(Icons.group, size: 15, color: Colors.grey),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Post content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(widget.userPost.postcontent),
          ),
          const SizedBox(height: 10),

          // Post image
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                widget.userPost.postimg,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Buttons row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.thumb_up),
                  label: Text(widget.userPost.isLiked ? 'Liked' : 'Like'),
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      showCommentBox = !showCommentBox;
                    });
                  },
                  icon: const Icon(Icons.chat_bubble),
                  label: Text('Comment (${widget.userPost.numComments})'),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share),
                  label: Text('Share (${widget.userPost.numshare})'),
                ),
              ],
            ),
          ),
          const Divider(),

          // Comment input box
          if (showCommentBox)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: commentController,
                      decoration: const InputDecoration(
                        hintText: 'Write a comment...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () => addComment(commentController.text),
                  ),
                ],
              ),
            ),

          // Comments header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text('All comments', style: boldTxtStyle1),
          ),

          // Static + temporary comments
          ...tempComments.map(
            (comment) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: commentLine(comment),
            ),
          ),
        ],
      ),
    );
  }
}
