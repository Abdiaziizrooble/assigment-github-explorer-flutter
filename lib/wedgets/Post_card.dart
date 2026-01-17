// import 'package:flutter/material.dart';

// class PostCard extends StatelessWidget {
//   const PostCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: Colors.grey[900],
//       margin: const EdgeInsets.all(8),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const ListTile(
//             leading: CircleAvatar(
//               backgroundImage: AssetImage("assets/Profile.jpg"),
//             ),
//             title: Text(
//               "Alfachemistry",
//               style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//             ),
//             subtitle: Text("8h · Public", style: TextStyle(color: Colors.grey)),
//             trailing: Icon(Icons.more_horiz, color: Colors.grey),
//           ),

//           Image.asset(
//             "assets/post.jpg",
//             width: double.infinity,
//             fit: BoxFit.cover,
//           ),

//           const Padding(
//             padding: EdgeInsets.all(8),
//             child: Text(
//               "Most people lose their day the night before.",
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
