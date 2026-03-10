class TaskModel {
  String title;
  String description;
  String date;
  String time;
  String level;
  bool isCompleted;
  String timeStamp;
  TaskModel({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.level,
    required this.isCompleted,
    required this.timeStamp
  });
  Map<String, dynamic> toJson() {
    return {
      "title": title,
      'description': description,
      'date': date,
      'time': time,
      'level': level,
      "isCompleted": isCompleted,
      'timeStamp':timeStamp
    };
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      title: json["title"],
      description: json["description"],
      date: json["date"],
      time: json["time"],
      level: json["level"],
      isCompleted: json["isCompleted"],
      timeStamp: json['timeStamp']
    );
  }
}
