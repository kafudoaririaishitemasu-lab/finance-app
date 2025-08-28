// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class HomeCard extends StatelessWidget {
//   final Image image;
//   final String name;
//   final String ticker;
//   final double percentage;
//
//   HomeCard({
//     required this.image,
//     required this.name,
//     required this.ticker,
//     required this.percentage,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.white,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.zero,
//         ),
//         surfaceTintColor: Colors.white,
//         shadowColor: Colors.black,
//       ),
//       child: Padding(
//         padding: const EdgeInsets.only(top: 16.0,bottom: 16),
//         child: Row(
//           children: [
//             image,
//             SizedBox(width: 16),
//             // Expanded(
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.black,
//                   ),
//                 ),
//                 Text(
//                   ticker,
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: Colors.grey,
//                   ),
//                 ),
//               ],
//             ),
//             Spacer(),
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(20),
//                 color: Colors.green[100],
//               ),
//               child: Text(
//                 '${percentage.toStringAsFixed(2)}%',
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.green[800],
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//             // ),
//           ],
//         ),
//       ),
//       onPressed: (){
//
//       },
//     );
//   }
// }





import 'package:finance_app/transaction/transaction_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeCard extends StatelessWidget {

  final AssetImage image;
  final String title;
  final String subtitle;
  final String amount;

  HomeCard({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.amount,
});
  @override
  Widget build(BuildContext context) {
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          surfaceTintColor: Colors.white,
          foregroundColor: Colors.grey,
        ),
        child: Padding(
          padding: EdgeInsets.only(top: 8.0,bottom: 8,left: 0,right: 0),
          child: Row(
            children: [
              CircleAvatar(
                backgroundImage: image ,
              ),
              SizedBox(width: 16.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12.0,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                amount,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => TransactionScreen()));
        },
      );
    }
  }
