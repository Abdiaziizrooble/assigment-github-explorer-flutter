// import 'package:flutter/material.dart';

// class FacebookHome extends StatelessWidget {
//   const FacebookHome({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,

//       /// TOP BAR
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         elevation: 0,
//         title: const Text(
//           "facebook",
//           style: TextStyle(
//             color: Colors.blue,
//             fontSize: 26,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         actions: const [
//           Icon(Icons.add_circle_outline),
//           SizedBox(width: 12),
//           Icon(Icons.search),
//           SizedBox(width: 12),
//           Icon(Icons.message),
//           SizedBox(width: 12),
//         ],
//       ),

//       /// BODY
//       body: ListView(
//         children: [
//           const SizedBox(height: 8),

//           /// WHAT'S ON YOUR MIND
//           Padding(
//             padding: const EdgeInsets.all(8),
//             child: Row(
//               children: const [
//                 CircleAvatar(
//                   radius: 20,
//                   backgroundImage: NetworkImage(
//                     "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTs21uPE13AsksPuFThy6cgjy1dBViqsvLHJw&s",
//                   ),
//                 ),
//                 SizedBox(width: 10),
//                 Expanded(
//                   child: Text(
//                     "What's on your mind?",
//                     style: TextStyle(color: Colors.grey),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           const Divider(color: Colors.grey),

//           /// STORIES
//           SizedBox(
//             height: 170,
//             child: ListView(
//               scrollDirection: Axis.horizontal,
//               children: [
//                 storyCard("Create story", "", true),
//                 storyCard(
//                   "maldini",
//                   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTs21uPE13AsksPuFThy6cgjy1dBViqsvLHJw&s",
//                   false,
//                 ),
//                 storyCard(
//                   "maldini",
//                   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSPQhnpfcljtF6BSyBVhSKVZQkdx4AWyuSxlA&s",
//                   false,
//                 ),
//                 storyCard(
//                   "maldini",
//                   "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvLmyBlYaDe0AEsqXY6sAXoYiurJc3V-hXtw&s",
//                   false,
//                 ),
//               ],
//             ),
//           ),

//           const Divider(color: Colors.grey),

//           /// POSTS
//           postCard(),
//           postCard(),
//         ],
//       ),

//       /// BOTTOM MENU
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.black,
//         selectedItemColor: Colors.blue,
//         unselectedItemColor: Colors.grey,
//         type: BottomNavigationBarType.fixed,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
//           BottomNavigationBarItem(icon: Icon(Icons.ondemand_video), label: ""),
//           BottomNavigationBarItem(icon: Icon(Icons.people), label: ""),
//           BottomNavigationBarItem(icon: Icon(Icons.notifications), label: ""),
//           BottomNavigationBarItem(icon: Icon(Icons.menu), label: ""),
//         ],
//       ),
//     );
//   }
// }

// /// ================= STORY CARD =================
// Widget storyCard(String name, String imageUrl, bool isCreate) {
//   return Container(
//     margin: const EdgeInsets.all(8),
//     width: 110,
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(12),
//       image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
//     ),
//     child: Stack(
//       children: [
//         if (isCreate)
//           const Positioned(
//             top: 8,
//             left: 8,
//             child: CircleAvatar(
//               radius: 16,
//               backgroundColor: Colors.blue,
//               child: Icon(Icons.add, color: Colors.white),
//             ),
//           ),
//         Positioned(
//           bottom: 8,
//           left: 6,
//           right: 6,
//           child: Text(
//             name,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 12,
//               fontWeight: FontWeight.bold,
//               shadows: [Shadow(blurRadius: 6, color: Colors.black)],
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }

// /// ================= POST CARD =================
// Widget postCard() {
//   return Card(
//     color: Colors.grey[900],
//     margin: const EdgeInsets.all(8),
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const ListTile(
//           leading: CircleAvatar(
//             backgroundImage: NetworkImage(
//               "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAfBFHpOdx_-bco8nV9STh_zIIa4BTXVtNUQ&s",
//             ),
//           ),
//           title: Text(
//             "maldini",
//             style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//           ),
//           subtitle: Text("8h · Public", style: TextStyle(color: Colors.grey)),
//           trailing: Icon(Icons.more_horiz, color: Colors.grey),
//         ),

//         Image.network(
//           "https://i.ytimg.com/vi/Pah2arSLVlg/hq720.jpg?sqp=-oaymwEhCK4FEIIDSFryq4qpAxMIARUAAAAAGAElAADIQj0AgKJD&rs=AOn4CLDUmRVWTSi1YBo19lt5UjGAIIfr2Q",
//           width: double.infinity,
//           fit: BoxFit.cover,
//         ),

//         const Padding(
//           padding: EdgeInsets.all(8),
//           child: Text(
//             "fotabll is enjoy  when you are teenager but  when you adult stop waching and playing fotabll my brother .",
//             style: TextStyle(color: Colors.white),
//           ),
//         ),

//         const SizedBox(height: 8),
//       ],
//     ),
//   );
// }
