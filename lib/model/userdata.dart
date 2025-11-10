import 'package:social_media_clone/model/account.dart';
import 'package:social_media_clone/model/friend.dart';
import 'package:social_media_clone/model/usercomment.dart';
import 'package:social_media_clone/model/userpost.dart';

class UserData {
  List<UserPost> userList = [
    UserPost(
      userimg: 'assets/Raven_Profile.jpeg',
      username: 'Raven',
      time: '2 hrs ago',
      postcontent: 'Had a great time at the Intram;',
      postimg: 'assets/Intrams.jpeg',
      numshare: '10',
      numComments: '24',
    ),
    UserPost(
      userimg: 'assets/Raven_Profile.jpeg',
      username: 'Raven',
      time: '1 hr ago',
      postcontent: 'Come and play with me! #MobileLegends',
      postimg: 'assets/ML.jpeg',
      numshare: '20',
      numComments: '15',
    ),
    UserPost(
      userimg: 'assets/Raven_Profile.jpeg',
      username: 'Raven',
      time: '30 mins ago',
      postcontent: 'Chistmas lights are so beautiful this year!',
      postimg: 'assets/Lights.jpeg',
      numshare: '5',
      numComments: '2',
    ),
  ];
  List<Friend> friendList = [
    Friend(name: 'Rejay', img: 'assets/Rejay.jpeg'),
    Friend(name: 'Gilgre', img: 'assets/Gilgre.jpeg'),
    Friend(name: 'Trisha', img: 'assets/Trisha.jpeg'),
    Friend(name: 'Rocky', img: 'assets/Rocky.jpeg'),
    Friend(name: 'Ervin', img: 'assets/Ervin.jpeg'),
  ];

  List<UserComment> commentList = [
    UserComment(
      commenterImg: 'assets/Trisha.jpeg',
      commenterName: 'Trisha',
      commenterContent: 'Wow, that looks amazing!',
      commenterTime: '1 hr ago',
    ),
    UserComment(
      commenterImg: 'assets/Rocky.jpeg',
      commenterName: 'Rocky',
      commenterContent: 'wowzer!',
      commenterTime: '30 mins ago',
    ),
    UserComment(
      commenterImg: 'assets/Ervin.jpeg',
      commenterName: 'Ervin',
      commenterContent: 'cool pick!',
      commenterTime: '15 mins ago',
    ),
  ];

  Account myUserAccount = Account(
    name: 'Raven Canedo',
    email: 'Rave@example.com',
    password: 'password123',
    img: 'assets/Raven_Profile.jpeg',
    numFollowers: '150',
    numFollowing: '200',
    numPosts: '75',
    numFriends: '50',
  );
}
