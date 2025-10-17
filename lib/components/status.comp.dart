import 'package:flutter/material.dart';

class StatusComp extends StatelessWidget {
  final Image imgProfile;
  final Image imgStatus;
  final String name;
  const StatusComp({super.key, required this.imgProfile,required this.imgStatus, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 180,
      margin: EdgeInsets.only(left: 10),
      // padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            child: Image(
              image: imgStatus.image,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            top: 10,
            left: 10,
            child: CircleAvatar(
              
              backgroundImage: imgProfile.image,
            ),
          ),
          Positioned(
            bottom: 0,
            left: 10,
            child: Text(
              name,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
