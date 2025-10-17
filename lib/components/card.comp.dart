import 'package:flutter/material.dart';

class CardComp extends StatelessWidget {
  final Image profileImg;
  final String title;
  final String subTit;
  final String? des;
  final Image mainImg;
  final Icon? like;
  final Icon? fav;
  final String? likeText;
  final String? comment;
  final String? view;

  const CardComp({
    super.key,
    required this.profileImg,
    required this.title,
    required this.subTit,
    this.des,
    required this.mainImg,
    this.like,
    this.fav,
    this.likeText,
    this.comment,
    this.view,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 43, 40, 40),
        border: Border(top: BorderSide(color: Colors.blueGrey, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          ListTile(
            leading: CircleAvatar(backgroundImage: profileImg.image),
            title: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Row(
              children: [
                Text(
                  subTit,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.people, color: Colors.white, size: 18),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.more_horiz, color: Colors.white, size: 30),
                SizedBox(width: 10),
                Icon(Icons.cancel_outlined, color: Colors.white),
              ],
            ),
          ),

          // Description (if available)
          if (des != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                des!,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),

          // Main Image
          Image(
            image: mainImg.image,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          // Like / Comment / Views info
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (like != null || fav != null)
                  Row(
                    children: [
                      if (like != null)
                        CircleAvatar(
                          backgroundColor: Colors.blue,
                          radius: 10,
                          child: Icon(like!.icon,
                              color: Colors.white, size: 15),
                        ),
                      if (fav != null)
                        CircleAvatar(
                          radius: 10,
                          backgroundColor: Colors.red,
                          child: Icon(fav!.icon,
                              color: Colors.white, size: 15),
                        ),
                      const SizedBox(width: 5),
                      Text(
                        likeText ?? "0",
                        style: const TextStyle(
                            fontSize: 18, color: Colors.white),
                      ),
                    ],
                  ),
                Row(
                  children: [
                    Text(comment ?? "0 comments",
                        style: const TextStyle(color: Colors.grey)),
                    const SizedBox(width: 5),
                    Text(view ?? "0 views",
                        style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),

          // Action buttons
          const Divider(color: Colors.grey),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildAction(Icons.thumb_up_alt_outlined, "Like"),
                _buildAction(Icons.comment_outlined, "Comment"),
                _buildAction(Icons.share_outlined, "Share"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAction(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: Colors.white),
        const SizedBox(width: 3),
        Text(label,
            style: const TextStyle(color: Colors.white, fontSize: 16)),
      ],
    );
  }
}
