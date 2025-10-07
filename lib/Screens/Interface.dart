import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_to_do/ToDo-DataBase/todo_db01.dart';
import 'package:new_to_do/ToDo-DataBase/todo_db02.dart';
import 'package:intl/intl.dart';

class Interface extends StatefulWidget {
  const Interface({super.key});

  @override
  State<Interface> createState() => _InterfaceState();
}

class _InterfaceState extends State<Interface> with TickerProviderStateMixin {
  bool _isClicked = false;
  bool _is_Clicked = false;
  final double ticksize = 16.0;
  int onSelectButton = 0;


//DATE and Time Functions.
  final Task_Name =TextEditingController();
  final Date =TextEditingController();
  final Start_Time = TextEditingController();
  final End_Time = TextEditingController();
  final Repeat = TextEditingController();
  final Category = TextEditingController();
// final TextEditingController =TextEditingController();
  DateTime? selectDate;
  Future<void>showDate()async{
    final DateTime? picked = await showDatePicker(context: context,
        firstDate: DateTime(2000), lastDate: DateTime(2050),
      initialDate: selectDate??DateTime.now()
    );
    if (selectDate !=Date){
      setState(() {
        // selectDate=picked;
        String FormattingDate=DateFormat('yyyy-mm-dd').format(picked!);
        Date.text=FormattingDate;
      });
    }
  }
  final TextEditingController StartTime =TextEditingController();
  final TextEditingController EndTime =TextEditingController();
  // final TextEditingController Task_Name =TextEditingController();

  TimeOfDay? selectTime;
  Future<void>showTime({required TextEditingController controller})async{
    final TimeOfDay? picked = await showTimePicker(context: context,
        initialTime: TimeOfDay.now()
    );
    if (picked != null){
      setState(() {
        // selectTime=picked;
        final now =DateTime.now();
        final formattedTime=DateFormat.Hm().format(DateTime(now.year,now.month,now.day,now.hour,now.minute),
        );
        // final FormattedTime =DateFormat('hh:mm a').format(formattedTime);
        setState(() {
          controller.text=formattedTime;
        });
        // =formattedTime;
      });
    }
  }

  String? selectedValue;
  List<String> selection = <String>['None', 'Daily', 'Weekly', 'Monthly'];

  //PastTask bottom Sheet.
  late AnimationController _Controller;
  void initState(){
    super.initState();
    _Controller=AnimationController(vsync: this,
    duration: Duration(
      milliseconds: 600,
        // seconds: ,
    )
    );
  }

  @override
  void dispose(){
    _Controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                  border:Border(bottom: BorderSide(color: Color(0xFFD3DDE7),width: 1)) ,
              ),
              child: ListTile(
                title: RichText(
                  text: TextSpan(
                    text: 'Today',
                    style: TextStyle(
                      fontFamily: 'Figtree-Bold',
                      fontSize: 44,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                trailing: Padding(
                  padding: EdgeInsets.all(0.0),
                  child: Icon(Icons.more_vert),
                ),
                subtitle: Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Text(
                    '10 September, Wednesday',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      fontFamily: 'Figtree-Regular',
                    ),
                  ),
                ),
              ),
            ),

            // SizedBox(height: 24),
            Padding(
              padding:EdgeInsets.only(left: 24,top: 24),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      width: 350,
                      height: 138,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.zero,
                        border: Border(
                          bottom: BorderSide(color: Color(0xFFD3DDE7), width: 1),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _isClicked = !_isClicked;
                              });
                            },
                            child: Container(
                              height: 24,
                              width: 24,
                              decoration: BoxDecoration(
                                color: _isClicked
                                    ? Color(0xFF005D70)
                                    : Colors.transparent,
                                border: Border.all(
                                  color: Color(0xFFC0C0C0),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: _isClicked
                                  ? Center(
                                      child: Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: ticksize,
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Container(
                                // height: 50,
                                width: 315,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.zero,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // RichText(text: TextSpan(text:'Study Session',style: TextStyle(color: Colors.black,))),
                                    Text(
                                      'Study Session',
                                      style: TextStyle(
                                        decoration: _isClicked
                                            ? TextDecoration.lineThrough
                                            : TextDecoration.none,
                                        decorationColor: Colors.grey,
                                        decorationThickness: 1,
                                        fontFamily: 'Figtree-SemiBold',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,

                                        color: _isClicked
                                            ? Colors.grey
                                            : Colors.black,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icon/solar_calendar-linear-mini.svg',
                                          colorFilter: ColorFilter.mode(
                                            _isClicked
                                                ? Colors.grey
                                                : Colors.black,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          '10 Sep at 05:25 AM',
                                          style: TextStyle(
                                            decoration: _isClicked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationThickness: 1,
                                            fontFamily: 'Figtree-Regular',
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12,
                                            decorationColor: Colors.grey,
                                            color: _isClicked
                                                ? Colors.grey
                                                : Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        SvgPicture.asset(
                                          'assets/icon/iconoir_repeat.svg',
                                          colorFilter: ColorFilter.mode(
                                            _isClicked
                                                ? Colors.grey
                                                : Colors.black,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          'Daily',
                                          style: TextStyle(
                                            decoration: _isClicked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationColor: Colors.grey,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Figtree-Regular',
                                            fontSize: 12,
                                            decorationThickness: 1,
                                            color: _isClicked
                                                ? Colors.grey
                                                : Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        SvgPicture.asset(
                                          'assets/icon/proicons_attach.svg',
                                          colorFilter: ColorFilter.mode(
                                            _isClicked
                                                ? Colors.grey
                                                : Colors.black,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          '2',
                                          style: TextStyle(
                                            decoration: _isClicked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationColor: Colors.grey,
                                            fontFamily: 'Figtree-Regular',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            decorationThickness: 1,
                                            color: _isClicked
                                                ? Colors.grey
                                                : Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 4),
                              Container(
                                height: 56,
                                width: 315,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Color(0xF0F2F2FF),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(width: 7),
                                        SvgPicture.asset(
                                          'assets/icon/iconoir_notes.svg',
                                          colorFilter: ColorFilter.mode(
                                            _isClicked
                                                ? Colors.grey
                                                : Colors.black,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          'Notes',
                                          style: TextStyle(
                                            decoration: _isClicked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationColor: Colors.grey,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: 'Figtree-SemiBold',
                                            fontSize: 12,
                                            decorationThickness: 1,
                                            color: _isClicked
                                                ? Colors.grey
                                                : Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 4),
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(width: 7),
                                        Text(
                                          '1 BHK With Parking',
                                          style: TextStyle(
                                            decoration: _isClicked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationColor: Colors.grey,
                                            fontFamily: 'Figtree-Regular',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            decorationThickness: 1,
                                            color: _isClicked
                                                ? Colors.grey
                                                : Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24),
                    Container(
                      width: 350,
                      height: 138,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.zero,
                        border: Border(
                          bottom: BorderSide(color: Color(0xFFD3DDE7), width: 1),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _is_Clicked = !_is_Clicked;
                              });
                            },
                            child: Container(
                              height: 24,
                              width: 24,
                              decoration: BoxDecoration(
                                color: _is_Clicked
                                    ? Color(0xFF005D70)
                                    : Colors.transparent,
                                border: Border.all(
                                  color: Color(0xFFC0C0C0),
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: _is_Clicked
                                  ? Center(
                                      child: Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: ticksize,
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                          SizedBox(width: 10),
                          Column(
                            children: [
                              Container(
                                height: 50,
                                width: 315,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.zero,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Study Session',
                                      style: TextStyle(
                                        decoration: _is_Clicked
                                            ? TextDecoration.lineThrough
                                            : TextDecoration.none,
                                        decorationColor: Colors.grey,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Figtree-SemiBold',
                                        fontSize: 14,
                                        decorationThickness: 1,
                                        color: _is_Clicked
                                            ? Colors.grey
                                            : Colors.black,
                                      ),
                                    ),
                                    // RichText(text: TextSpan(text:'Study Session',style: TextStyle(color: Colors.black,))),
                                    // Text('Study Session',),
                                    SizedBox(height: 5),
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          'assets/icon/solar_calendar-linear-mini.svg',
                                          colorFilter: ColorFilter.mode(
                                            _is_Clicked
                                                ? Colors.grey
                                                : Colors.black,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          '10 Sep at 05:25 AM',
                                          style: TextStyle(
                                            decoration: _is_Clicked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationThickness: 1,
                                            fontFamily: 'Figtree-Regular',
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12,
                                            decorationColor: Colors.grey,
                                            color: _is_Clicked
                                                ? Colors.grey
                                                : Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        SvgPicture.asset(
                                          'assets/icon/iconoir_repeat.svg',
                                          colorFilter: ColorFilter.mode(
                                            _is_Clicked
                                                ? Colors.grey
                                                : Colors.black,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          'Daily',
                                          style: TextStyle(
                                            decoration: _is_Clicked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationColor: Colors.grey,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12,
                                            fontFamily: 'Figtree-Regular',
                                            decorationThickness: 1,
                                            color: _is_Clicked
                                                ? Colors.grey
                                                : Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        SvgPicture.asset(
                                          'assets/icon/proicons_attach.svg',
                                          colorFilter: ColorFilter.mode(
                                            _is_Clicked
                                                ? Colors.grey
                                                : Colors.black,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          '2',
                                          style: TextStyle(
                                            decoration: _is_Clicked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationColor: Colors.grey,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Figtree-Regular',
                                            fontSize: 12,
                                            decorationThickness: 1,
                                            color: _is_Clicked
                                                ? Colors.grey
                                                : Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 4),
                              Container(
                                height: 56,
                                width: 315,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Color(0xF0F2F2FF),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(width: 7),
                                        SvgPicture.asset(
                                          'assets/icon/iconoir_notes.svg',
                                          colorFilter: ColorFilter.mode(
                                            _is_Clicked
                                                ? Colors.grey
                                                : Colors.black,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          'Notes',
                                          style: TextStyle(
                                            decoration: _is_Clicked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationColor: Colors.grey,
                                            decorationThickness: 1,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: 'Figtree-SemiBold',
                                            fontSize: 12,
                                            color: _is_Clicked
                                                ? Colors.grey
                                                : Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 4),
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(width: 7),
                                        Text(
                                          '1 BHK With Parking',
                                          style: TextStyle(
                                            decoration: _is_Clicked
                                                ? TextDecoration.lineThrough
                                                : TextDecoration.none,
                                            decorationColor: Colors.grey,
                                            decorationThickness: 1,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Figtree-Regular',
                                            fontSize: 12,
                                            color: _is_Clicked
                                                ? Colors.grey
                                                : Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // bottomSheet: BottomSheet(onClosing: onClosing, builder: builder),
      floatingActionButton: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          SizedBox(width: 40),
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                showDragHandle: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),

                builder: (BuildContext contex) {
                  return FractionallySizedBox(
                    heightFactor: 0.81,
                    child: Center(
                      child: SingleChildScrollView(child: Column(children: [])),
                    ),
                  );
                },
              );
            },
            child: Container(
              height: 36,
              width: 87,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: Color(0xFF005D70),
              ),
              child: Center(
                child: Text(
                  'Past Task',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Figtree-SemiBold',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 220),
          SizedBox(
            height: 64,
            width: 64,
            child: FloatingActionButton(
              onPressed: () {
                setState(() {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    showDragHandle: true,
                    transitionAnimationController: _Controller,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    builder: (context) {
                      return FractionallySizedBox(
                        heightFactor: 0.81,
                        // widthFactor: MediaQuery.of(context).size.width ,
                        child: SafeArea(
                          child: ListView(
                            // width: MediaQuery.of(context).size.width,
                            // padding: EdgeInsets.symmetric(horizontal: 24),
                            children: [
                              Padding(
                                padding:EdgeInsets.only(left: 24.0,right: 24),
                                child: Text(
                                  'Add Task',
                                  style: TextStyle(
                                    fontFamily: 'Figtree-SemiBold',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 20,
                                  ),
                                ),
                              ),
                              SizedBox(height: 50),
                              ListTile(
                                title: Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: 16.0,
                                  ),
                                  child: Text(
                                    'Task Name',
                                    style: TextStyle(
                                      fontFamily: 'Figtree-SemiBold',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                subtitle: TextField(
                                  controller: Task_Name,
                                  decoration: InputDecoration(
                                    hintText: 'Enter Task Name',
                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(16),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 32),
                              ListTile(
                                title: Padding(
                                  padding:EdgeInsets.only(
                                    bottom: 16.0,
                                  ),
                                  child: Text(
                                    'Date',
                                    style: TextStyle(
                                      fontFamily: 'Figtree-SemiBold',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                subtitle: TextField(
                                  readOnly: true,
                                  onTap: showDate,
                                  controller: Date,
                                  decoration: InputDecoration(
                                    hintText: "$selectDate",
                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(16),
                                    ),
                                    suffixIcon: Padding(
                                      padding: const EdgeInsets.all(
                                        8.0,
                                      ),
                                        child: SvgPicture.asset(
                                          'assets/icon/IconSet.svg',
                                          height: 24,
                                          width: 24,
                                        ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 32),
                              Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(
                                      left: 21.0,
                                      right: 21.0,
                                    ),
                                    child: Row(
                                      children: [
                                        // Start Time
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Start Time',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight:
                                                      FontWeight.w600,
                                                  fontFamily:
                                                      'Figtree-SemiBold',
                                                ),
                                              ),
                                              SizedBox(height: 16),
                                              SizedBox(
                                                width: 156.5,
                                                height: 56,
                                                child: TextField(
                                                  readOnly: true,
                                                  onTap: (){
                                                    showTime(controller: Start_Time);
                                                  },
                                                  controller: Start_Time,
                                                  decoration: InputDecoration(
                                                    hintText: "$selectTime",
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            16,
                                                          ),
                                                    ),
                                                    suffixIcon: Padding(
                                                      padding:
                                                          EdgeInsets.only(right: 12,
                                                          ),
                                                      child: GestureDetector(
                                                        onTap: (){
                                                          showTime(controller: Start_Time);
                                                        },
                                                        child: SvgPicture.asset(
                                                          'assets/icon/mdi-light_clock.svg',
                                                          height: 19,
                                                          width: 19,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(width: 32),

                                        // End Time
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'End Time',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight:
                                                      FontWeight.w600,
                                                  fontFamily:
                                                      'Figtree-SemiBold',
                                                ),
                                              ),
                                              SizedBox(height: 16),
                                              SizedBox(
                                                height: 56,
                                                width: 156.5,
                                                child: TextField(
                                                  readOnly: true,
                                                  onTap: (){
                                                    showTime(controller: End_Time);
                                                  },
                                                  controller: End_Time,
                                                  decoration: InputDecoration(
                                                    hintText: "$selectTime",
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            16,
                                                          ),
                                                    ),
                                                    suffixIcon: Padding(
                                                      padding:
                                                          EdgeInsets.only(right: 12.0,
                                                          ),
                                                      child: GestureDetector(
                                                        onTap:(){
                                                          showTime(controller: End_Time);
                                                        },
                                                        child: SvgPicture.asset(
                                                          'assets/icon/mdi-light_clock.svg',
                                                          height: 19,
                                                          width: 19,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 32),
                              ListTile(
                                title: Padding(
                                  padding: EdgeInsets.only(bottom: 8.0),
                                  child: Text(
                                    'Repeat',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Figtree-SemiBold',
                                    ),
                                  ),
                                ),
                                subtitle: DropdownButtonFormField(
                                  decoration: InputDecoration(
                                    hintText: 'None',
                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(16),
                                    ),
                                    contentPadding:
                                        EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 16,
                                        ),
                                  ),
                                  items: selection
                                      .map<DropdownMenuItem<String>>((
                                        String value,
                                      ) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      })
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedValue = value;
                                    });
                                  },
                                ),
                              ),

                              SizedBox(height: 32),
                              ListTile(
                                title: Padding(
                                  padding: EdgeInsets.only(bottom: 8.0),
                                  child: Text(
                                    'Category',
                                    style: TextStyle(
                                      fontFamily: 'Figtree-SemiBold',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                subtitle: DropdownButtonFormField(
                                  decoration: InputDecoration(
                                    hintText: 'None',
                                    border: OutlineInputBorder(
                                      borderRadius:
                                          BorderRadius.circular(16),
                                    ),
                                    contentPadding:
                                        EdgeInsets.symmetric(
                                          vertical: 16,
                                          horizontal: 12,
                                        ),
                                  ),
                                  items: selection
                                      .map<DropdownMenuItem<String>>((
                                        String value,
                                      ) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      })
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {

                                      selectedValue = value;
                                    });
                                  },
                                ),
                              ),

                              SizedBox(height: 32),
                              ListTile(
                                title: Padding(
                                  padding: EdgeInsets.only(bottom: 8.0),
                                  child: Text(
                                    'Color',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                subtitle: Wrap(
                                  spacing: 20,
                                  runSpacing: 20,
                                  children: [
                                    GestureDetector(
                                      child: Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          color: Color(0xFFF29191),
                                        ),
                                      ),
                                      onTap: () {
                                        setState(() {});
                                      },
                                    ),
                                    GestureDetector(
                                      child: Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          color: Color(0xFFFFE566),
                                        ),
                                      ),
                                      onTap: () {
                                        setState(() {});
                                      },
                                    ),
                                    GestureDetector(
                                      child: Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          color: Color(0xFFB8E5A1),
                                        ),
                                      ),
                                      onTap: () {
                                        setState(() {});
                                      },
                                    ),
                                    GestureDetector(
                                      child: Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          color: Color(0xFF91F2C2),
                                        ),
                                      ),
                                      onTap: () {
                                        setState(() {});
                                      },
                                    ),
                                    GestureDetector(
                                      child: Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          color: Color(0xFFA1CFE5),
                                        ),
                                      ),
                                      onTap: () {
                                        setState(() {});
                                      },
                                    ),
                                    GestureDetector(
                                      child: Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          color: Color(0xFFF288F2),
                                        ),
                                      ),
                                      onTap: () {},
                                    ),
                                    GestureDetector(
                                      child: Container(
                                        width: 48,
                                        height: 48,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          color: Color(0xFFA191F2),
                                        ),
                                      ),
                                      onTap: () {},
                                    ),

                                    GestureDetector(
                                      child: Container(
                                        width: MediaQuery.of(
                                          context,
                                        ).size.width,
                                        height: 56,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          color: Color(0xFF005D70),
                                        ),
                                        child: Row(
                                          // crossAxisAlignment:CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.only(
                                                right: 3.0,
                                              ),
                                              child: Icon(
                                                Icons.add,
                                                color: Colors.white,
                                                size: 24,
                                              ),
                                            ),
                                            Text(
                                              'Create Task',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontFamily:
                                                    'Figtree-SemiBold',
                                                fontSize: 20,
                                                fontWeight:
                                                    FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      onTap: () async {
                                        _insertData_DB();
                                        Navigator.pop(context);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                });
              },
              child: Icon(Icons.add, color: Colors.white, size: 32),
              backgroundColor: Color(0xFF005D70),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: onSelectButton,
        onTap: (value) {
          setState(() {
            onSelectButton = value;
          });
        },
        type: BottomNavigationBarType.fixed,

        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icon/solar_calendar-linear.svg',
              colorFilter: ColorFilter.mode(
                onSelectButton == 0 ? Color(0xFF005D70) : Colors.black54,
                BlendMode.srcIn,
              ),
              height: 32,
            ),
            label: 'Today',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icon/Completed.svg',
              colorFilter: ColorFilter.mode(
                onSelectButton == 1 ? Color(0xFF005D70) : Colors.black54,
                BlendMode.srcIn,
              ),
              height: 32,
            ),
            label: 'Completed',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icon/check-tick.svg',
              colorFilter: ColorFilter.mode(
                onSelectButton == 2 ? Color(0xFF005D70) : Colors.black54,
                BlendMode.srcIn,
              ),
              height: 32,
            ),
            label: 'Upcoming',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icon/mage_settings.svg',
              colorFilter: ColorFilter.mode(
                onSelectButton == 3 ? Color(0xFF005D70) : Colors.black54,
                BlendMode.srcIn,
              ),
              height: 32,
            ),
            label: 'Setting',
          ),
        ],
        selectedItemColor: Color(0xFF005D70),
        unselectedItemColor: Colors.black54,
        selectedLabelStyle: TextStyle(
          fontFamily: 'Figtree-Bold',
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: 'Figtree-SemiBold',
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
  _insertData_DB()async{
    final DataDB =Data_DB(
        Task_Name: Task_Name.text,
        Date: DateTime.parse(Date.text),
        Start_Time: DateTime.parse(Start_Time.text),
        End_Time: DateTime.parse(End_Time.text),
        Repeat: Repeat.text,
        Category: Category.text);
    await ToDo_DB.insert(Data_DB:DataDB);
  }
}
