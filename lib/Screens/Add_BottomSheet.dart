// import 'package:flutter/material.dart';
// import 'package:new_to_do/ToDo-DataBase/todo_db01.dart';
// import 'package:new_to_do/ToDo-DataBase/todo_db02.dart';
// import 'package:intl/intl.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// class BottomSheet extends StatefulWidget {
//   const BottomSheet({super.key});
//
//   @override
//   State<BottomSheet> createState() => _BottomSheetState();
// }
//
// class _BottomSheetState extends State<BottomSheet> {
//   @override
//   Widget build(BuildContext context) {
//     return FractionallySizedBox(
//       heightFactor: 0.81,
//       // widthFactor: MediaQuery.of(context).size.width ,
//       child: SafeArea(
//         child: ListView(
//           // width: MediaQuery.of(context).size.width,
//           // padding: EdgeInsets.symmetric(horizontal: 24),
//           children: [
//             Padding(
//               padding:EdgeInsets.only(left: 24.0,right: 24),
//               child: Text(
//                 'Add Task',
//                 style: TextStyle(
//                   fontFamily: 'Figtree-SemiBold',
//                   fontWeight: FontWeight.w600,
//                   fontSize: 20,
//                 ),
//               ),
//             ),
//             SizedBox(height: 50),
//             ListTile(
//               title: Padding(
//                 padding: const EdgeInsets.only(
//                   bottom: 16.0,
//                 ),
//                 child: Text(
//                   'Task Name',
//                   style: TextStyle(
//                     fontFamily: 'Figtree-SemiBold',
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//               subtitle: TextField(
//                 controller: Task_Name,
//                 decoration: InputDecoration(
//                   hintText: 'Enter Task Name',
//                   border: OutlineInputBorder(
//                     borderRadius:
//                     BorderRadius.circular(16),
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: 32),
//             ListTile(
//               title: Padding(
//                 padding:EdgeInsets.only(
//                   bottom: 16.0,
//                 ),
//                 child: Text(
//                   'Date',
//                   style: TextStyle(
//                     fontFamily: 'Figtree-SemiBold',
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//               subtitle: TextField(
//                 readOnly: true,
//                 onTap: showDate,
//                 controller: Date,
//                 decoration: InputDecoration(
//                   hintText: "$selectDate",
//                   border: OutlineInputBorder(
//                     borderRadius:
//                     BorderRadius.circular(16),
//                   ),
//                   suffixIcon: Padding(
//                     padding: const EdgeInsets.all(
//                       8.0,
//                     ),
//                     child: SvgPicture.asset(
//                       'assets/icon/IconSet.svg',
//                       height: 24,
//                       width: 24,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: 32),
//             Column(
//               children: [
//                 Padding(
//                   padding: EdgeInsets.only(
//                     left: 21.0,
//                     right: 21.0,
//                   ),
//                   child: Row(
//                     children: [
//                       // Start Time
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment:
//                           CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Start Time',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight:
//                                 FontWeight.w600,
//                                 fontFamily:
//                                 'Figtree-SemiBold',
//                               ),
//                             ),
//                             SizedBox(height: 16),
//                             SizedBox(
//                               width: 156.5,
//                               height: 56,
//                               child: TextField(
//                                 readOnly: true,
//                                 onTap: (){
//                                   showTime(controller: Start_Time);
//                                 },
//                                 controller: Start_Time,
//                                 decoration: InputDecoration(
//                                   hintText: "$selectTime",
//                                   border: OutlineInputBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(
//                                       16,
//                                     ),
//                                   ),
//                                   suffixIcon: Padding(
//                                     padding:
//                                     EdgeInsets.only(right: 12,
//                                     ),
//                                     child: GestureDetector(
//                                       onTap: (){
//                                         showTime(controller: Start_Time);
//                                       },
//                                       child: SvgPicture.asset(
//                                         'assets/icon/mdi-light_clock.svg',
//                                         height: 19,
//                                         width: 19,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       SizedBox(width: 32),
//
//                       // End Time
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment:
//                           CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'End Time',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight:
//                                 FontWeight.w600,
//                                 fontFamily:
//                                 'Figtree-SemiBold',
//                               ),
//                             ),
//                             SizedBox(height: 16),
//                             SizedBox(
//                               height: 56,
//                               width: 156.5,
//                               child: TextField(
//                                 readOnly: true,
//                                 onTap: (){
//                                   showTime(controller: End_Time);
//                                 },
//                                 controller: End_Time,
//                                 decoration: InputDecoration(
//                                   hintText: "$selectTime",
//                                   border: OutlineInputBorder(
//                                     borderRadius:
//                                     BorderRadius.circular(
//                                       16,
//                                     ),
//                                   ),
//                                   suffixIcon: Padding(
//                                     padding:
//                                     EdgeInsets.only(right: 12.0,
//                                     ),
//                                     child: GestureDetector(
//                                       onTap:(){
//                                         showTime(controller: End_Time);
//                                       },
//                                       child: SvgPicture.asset(
//                                         'assets/icon/mdi-light_clock.svg',
//                                         height: 19,
//                                         width: 19,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//
//             SizedBox(height: 32),
//             ListTile(
//               title: Padding(
//                 padding: EdgeInsets.only(bottom: 8.0),
//                 child: Text(
//                   'Repeat',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     fontFamily: 'Figtree-SemiBold',
//                   ),
//                 ),
//               ),
//               subtitle: DropdownButtonFormField(
//                 decoration: InputDecoration(
//                   hintText: 'None',
//                   border: OutlineInputBorder(
//                     borderRadius:
//                     BorderRadius.circular(16),
//                   ),
//                   contentPadding:
//                   EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 16,
//                   ),
//                 ),
//                 items: selection
//                     .map<DropdownMenuItem<String>>((
//                     String value,
//                     ) {
//                   return DropdownMenuItem<String>(
//                     value: value,
//                     child: Text(value),
//                   );
//                 })
//                     .toList(),
//                 onChanged: (value) {
//                   setState(() {
//                     selectedValue = value;
//                   });
//                 },
//               ),
//             ),
//
//             SizedBox(height: 32),
//             ListTile(
//               title: Padding(
//                 padding: EdgeInsets.only(bottom: 8.0),
//                 child: Text(
//                   'Category',
//                   style: TextStyle(
//                     fontFamily: 'Figtree-SemiBold',
//                     fontWeight: FontWeight.w600,
//                     fontSize: 16,
//                   ),
//                 ),
//               ),
//               subtitle: DropdownButtonFormField(
//                 decoration: InputDecoration(
//                   hintText: 'None',
//                   border: OutlineInputBorder(
//                     borderRadius:
//                     BorderRadius.circular(16),
//                   ),
//                   contentPadding:
//                   EdgeInsets.symmetric(
//                     vertical: 16,
//                     horizontal: 12,
//                   ),
//                 ),
//                 items: selection
//                     .map<DropdownMenuItem<String>>((
//                     String value,
//                     ) {
//                   return DropdownMenuItem<String>(
//                     value: value,
//                     child: Text(value),
//                   );
//                 })
//                     .toList(),
//                 onChanged: (value) {
//                   setState(() {
//
//                     selectedValue = value;
//                   });
//                 },
//               ),
//             ),
//
//             SizedBox(height: 32),
//             ListTile(
//               title: Padding(
//                 padding: EdgeInsets.only(bottom: 8.0),
//                 child: Text(
//                   'Color',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//               subtitle: Wrap(
//                 spacing: 20,
//                 runSpacing: 20,
//                 children: [
//                   GestureDetector(
//                     child: Container(
//                       width: 48,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         borderRadius:
//                         BorderRadius.circular(16),
//                         color: Color(0xFFF29191),
//                       ),
//                     ),
//                     onTap: () {
//                       setState(() {});
//                     },
//                   ),
//                   GestureDetector(
//                     child: Container(
//                       width: 48,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         borderRadius:
//                         BorderRadius.circular(16),
//                         color: Color(0xFFFFE566),
//                       ),
//                     ),
//                     onTap: () {
//                       setState(() {});
//                     },
//                   ),
//                   GestureDetector(
//                     child: Container(
//                       width: 48,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         borderRadius:
//                         BorderRadius.circular(16),
//                         color: Color(0xFFB8E5A1),
//                       ),
//                     ),
//                     onTap: () {
//                       setState(() {});
//                     },
//                   ),
//                   GestureDetector(
//                     child: Container(
//                       width: 48,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         borderRadius:
//                         BorderRadius.circular(16),
//                         color: Color(0xFF91F2C2),
//                       ),
//                     ),
//                     onTap: () {
//                       setState(() {});
//                     },
//                   ),
//                   GestureDetector(
//                     child: Container(
//                       width: 48,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         borderRadius:
//                         BorderRadius.circular(16),
//                         color: Color(0xFFA1CFE5),
//                       ),
//                     ),
//                     onTap: () {
//                       setState(() {});
//                     },
//                   ),
//                   GestureDetector(
//                     child: Container(
//                       width: 48,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         borderRadius:
//                         BorderRadius.circular(16),
//                         color: Color(0xFFF288F2),
//                       ),
//                     ),
//                     onTap: () {},
//                   ),
//                   GestureDetector(
//                     child: Container(
//                       width: 48,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         borderRadius:
//                         BorderRadius.circular(16),
//                         color: Color(0xFFA191F2),
//                       ),
//                     ),
//                     onTap: () {},
//                   ),
//
//                   GestureDetector(
//                     child: Container(
//                       width: MediaQuery.of(
//                         context,
//                       ).size.width,
//                       height: 56,
//                       decoration: BoxDecoration(
//                         borderRadius:
//                         BorderRadius.circular(16),
//                         color: Color(0xFF005D70),
//                       ),
//                       child: Row(
//                         // crossAxisAlignment:CrossAxisAlignment.center,
//                         mainAxisAlignment:
//                         MainAxisAlignment.center,
//                         children: [
//                           Padding(
//                             padding: EdgeInsets.only(
//                               right: 3.0,
//                             ),
//                             child: Icon(
//                               Icons.add,
//                               color: Colors.white,
//                               size: 24,
//                             ),
//                           ),
//                           Text(
//                             'Create Task',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontFamily:
//                               'Figtree-SemiBold',
//                               fontSize: 20,
//                               fontWeight:
//                               FontWeight.w600,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     onTap: () async {
//                       _insertData_DB();
//                       Navigator.pop(context);
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );;
//   }
// }
