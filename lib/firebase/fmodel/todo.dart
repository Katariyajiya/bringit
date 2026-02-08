import 'package:cloud_firestore/cloud_firestore.dart';

class Todo
{
   String Task;
   bool IsDone;
   Timestamp UpdatedOn;
   Timestamp CreatedOn;

   Todo({
     required this.Task,
     required this.IsDone,
     required this.CreatedOn,
     required this.UpdatedOn
  });

   Todo.fromJson(Map<String,Object?> json) : this(
     Task: json['Task']! as String ,
     IsDone: json['IsDone']! as bool,
     CreatedOn: json['CreatedOn']! as Timestamp,
     UpdatedOn: json['UpdatedOn']! as Timestamp,
   );

   Todo copyWith({
     String? Task,
     bool? IsDone,
     Timestamp? CreatedOn,
     Timestamp? UpdatedOn,
  }){
      return Todo(
          Task: Task??this.Task,
          IsDone: IsDone??this.IsDone,
          CreatedOn: CreatedOn??this.CreatedOn,
          UpdatedOn: UpdatedOn??this.UpdatedOn,
      );
   }

   Map<String,Object?> toJson(){
     return {
       'Task' : Task,
       'IsDone':IsDone,
       'CreatedOn':CreatedOn,
       'UpdatedOn':UpdatedOn
     };
   }
}