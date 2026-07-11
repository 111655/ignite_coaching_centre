class MessageModel{
  final int? id;
  final String title ;
  final String body ;
  final String date ;
  final String read ;
  final String time ;
  final String description ;

  MessageModel({this.id , required this.title ,required this.body ,required this.read ,
    required this.time ,required this.date, required this.description,
  });

  MessageModel.fromMap(Map<String , dynamic> res):
        id = res['id'],
        title = res['title'],
        body = res['body'],
        date = res['date'],
        read = res['read'],
        time = res['time'],
        description = res['description']
  ;

  Map<String, Object?> toMap(){

    return {
      'id' : id,
      'title' : title,
      'body' : body,
      'date' : date,
      'read' : read,
      'time' : time,
      'description' : description,
    };
  }

}