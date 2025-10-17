import 'package:facebook_clone/components/card.comp.dart';
import 'package:facebook_clone/components/status.comp.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(CloneScreen());
}

class CloneScreen extends StatefulWidget {
  const CloneScreen({super.key});

  @override
  State<CloneScreen> createState() => _CloneScreenState();
}

class _CloneScreenState extends State<CloneScreen> {
  num change = 0;
  final List<Map<String, dynamic>> posts = [
    {
      "profileImg": "assets/images/Profile2.jpg",
      "title": "Soban Ahmed",
      "subTit": "1d",
      "mainImg": "assets/images/Status1.jpg",
      "des": "Hello",
      "like": Icons.thumb_up_alt_outlined,
      "fav": Icons.favorite_border_outlined,
      "likeText": "4.1k",
      "comment": "2.5k Comments",
      "view": "5.8k views",
    },
    {
      "profileImg": "assets/images/Profile3.jpg",
      "title": "Abdul Rafay",
      "subTit": "5d",
      "mainImg": "assets/images/Status2.jpg",
      "des": "This is best Image",
      "like": Icons.thumb_up_alt_outlined,
      "fav": Icons.favorite_border_outlined,
      "likeText": "4.1k",
      "comment": "7.5k Comments",
      "view": "9.8k views",
    },
    {
      "profileImg": "assets/images/Profile4.jpg",
      "title": "Maaz",
      "subTit": "3d",
      "mainImg": "assets/images/Status3.jpg",
      "des": "Hello",
      "like": Icons.thumb_up_alt_outlined,
      "fav": Icons.favorite_border_outlined,
      "likeText": "4.1k",
      "comment": "2.5k Comments",
      "view": "5.8k views",
    },
    {
      "profileImg": "assets/images/Profile5.jpg",
      "title": "Sudais Ahmed",
      "subTit": "9d",
      "mainImg": "assets/images/Status4.jpg",
      "des": "Hello",
      "like": Icons.thumb_up_alt_outlined,
      "fav": Icons.favorite_border_outlined,
      "likeText": "3.1k",
      "comment": "3.5k Comments",
      "view": "4.8k views",
    },
    {
      "profileImg": "assets/images/Profile6.jpg",
      "title": "Arsalan Ahmed",
      "subTit": "5d",
      "mainImg": "assets/images/Status5.jpg",
      "des": "Hello",
      "like": Icons.thumb_up_alt_outlined,
      "fav": Icons.favorite_border_outlined,
      "likeText": "4.5k",
      "comment": "2.8k Comments",
      "view": "5.9k views",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 36, 35, 35),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 36, 35, 35),
        title: Text(
          "facebook",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Row(
            children: [
              Container(
                margin: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 2),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Icon(Icons.add, color: Colors.white, size: 25),
              ),
              Container(
                margin: EdgeInsets.all(10),
                child: Icon(Icons.search, color: Colors.white, size: 35),
              ),
              Container(
                margin: EdgeInsets.all(10),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      FontAwesomeIcons.facebookMessenger,
                      size: 35,
                      color: Colors.white,
                    ),
                    Positioned(
                      top: -3,
                      right: -3,
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.red,
                        child: Text(
                          "5",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.white70, width: 1),
              ),
            ),
            padding: EdgeInsets.only(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildIcon(Icons.home_filled, 0),
                _buildIcon(Icons.people, 2),
                _buildIcon(Icons.ondemand_video_rounded, 3),
                _buildIcon(Icons.storefront_rounded, 4),
                _buildIcon(Icons.notifications, 5),
                _buildIcon(Icons.menu, 6),
              ],
            ),
          ),
        ),
      ),
      body: Container(
        margin: EdgeInsets.only(top: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Child 1
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: AssetImage("assets/images/Profile.jpg"),
                ),
                title: TextField(
                  decoration: InputDecoration(
                    hintText: "What's on your mind?",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide(color: Colors.white, width: 2),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    hintStyle: TextStyle(color: Colors.white70),
                  ),
                  style: TextStyle(color: Colors.white),
                ),
                trailing: Icon(Icons.wallpaper, size: 30, color: Colors.yellow),
              ),
              // Child 2
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Colors.grey, width: 3),
                      bottom: BorderSide(color: Colors.grey, width: 3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 120,
                        height: 180,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                          color: Colors.white,
                        ),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Image.asset(
                              "assets/images/Profile.jpg",
                              height: 130,
                              width: double.infinity,
                            ),
                            Positioned(
                              bottom: 30,
                              left: 37,
                              child: Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.blueAccent,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(25),
                                  ),
                                ),
                                child: Icon(Icons.add),
                              ),
                            ),
                            Positioned(
                              bottom: 2,
                              left: 15,
                              child: Text(
                                "Create story",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      StatusComp(
                        imgProfile: Image.asset("assets/images/Profile2.jpg"),
                        imgStatus: Image.asset("assets/images/Status1.jpg"),
                        name: "Soban Nisar",
                      ),
                      StatusComp(
                        imgProfile: Image.asset("assets/images/Profile3.jpg"),
                        imgStatus: Image.asset("assets/images/Status2.jpg"),
                        name: "Soban Nisar",
                      ),
                      StatusComp(
                        imgProfile: Image.asset("assets/images/Profile4.jpg"),
                        imgStatus: Image.asset("assets/images/Status3.jpg"),
                        name: "Soban Nisar",
                      ),
                      StatusComp(
                        imgProfile: Image.asset("assets/images/Profile5.jpg"),
                        imgStatus: Image.asset("assets/images/Status4.jpg"),
                        name: "Soban Nisar",
                      ),
                      StatusComp(
                        imgProfile: Image.asset("assets/images/Profile6.jpg"),
                        imgStatus: Image.asset("assets/images/Status5.jpg"),
                        name: "Soban Nisar",
                      ),
                    ],
                  ),
                ),
              ),
              // Child 3
              Column(
                children: posts.map((post) {
                  return CardComp(
                    profileImg: Image.asset(post["profileImg"]),
                    title: post["title"],
                    subTit: post["subTit"],
                    mainImg: Image.asset(post["mainImg"]),
                    des: post["des"],
                    like: Icon(post["like"]),
                    fav: Icon(post["fav"]),
                    likeText: post["likeText"],
                    comment: post["comment"],
                    view: post["view"],
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(IconData icon, index) {
    bool isActive = change == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          change = index;
        });
      },
      child: Icon(
        icon,
        size: 30,
        color: isActive ? Colors.blue[400] : Colors.white,
      ),
    );
  }
}
