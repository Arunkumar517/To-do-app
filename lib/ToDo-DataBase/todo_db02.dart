class Data_DB {
  int? id;
  String Task_Name, Repeat, Category;
  DateTime Date, Start_Time, End_Time;

  Data_DB({
    this.id,
      required this.Task_Name,
      required this.Date,
      required this.Start_Time,
      required this.End_Time,
      required this.Repeat,
      required this.Category,
  });

  Map<String,dynamic>tomap(){
    return{
      'Task_Name':Task_Name,
      'Date':Date.toLocal(),
      'Start_Time':Start_Time.toLocal(),
      'End_Time':End_Time.toLocal(),
      'Repeat':Repeat,
      'Category':Category
    };
  }

  // factory TodoMOdel.
}