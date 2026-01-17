// import 'package:flutter/material.dart';

// class StoryCard extends StatelessWidget {
//   final String name;
//   final String imagePath;
//   final bool isCreate;

//   const StoryCard({
//     super.key,
//     required this.name,
//     required this.imagePath,
//     required this.isCreate,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.all(8),
//       width: 110,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         image: DecorationImage(
//           image: AssetImage(imagePath),
//           fit: BoxFit.cover,
//         ),
//       ),
//       child: Stack(
//         children: [
//           if (isCreate)
//             const Positioned(
//               top: 8,
//               left: 8,
//               child: CircleAvatar(
//                 radius: 16,
//                 backgroundColor: Colors.blue,
//                 child: Icon(Icons.add, color: Colors.white),
//               ),
//             ),
//           Positioned(
//             bottom: 8,
//             left: 6,
//             right: 6,
//             child: Text(
//               name,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 12,
//                 fontWeight: FontWeight.bold,
//                 shadows: [Shadow(blurRadius: 6, color: Colors.black)],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
