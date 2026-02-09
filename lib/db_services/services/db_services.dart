import 'package:bringit/db_services/model/remainder.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

const String TODO_COLLECTION_REF = "remainder";

class DbServices{

  final _firestore = FirebaseFirestore.instance;

  late final CollectionReference _rmRef ;

  DbServices(){
    _rmRef = _firestore.collection(TODO_COLLECTION_REF)
        .withConverter<Remainder>(
        fromFirestore: (snapshots,_) => Remainder.fromJson(snapshots.data()!,),
        toFirestore: (remainder,_)=> remainder.toJson());
  }

    Stream<QuerySnapshot> getTodos(){
      return _rmRef.snapshots();
    }
    void addTodo(Remainder remainder) async{
      _rmRef.add(remainder);
    }
    void updateTodo(String rmId,Remainder remainder){
      _rmRef.doc(rmId).update(remainder.toJson());
    }
    void deleteTodo(String todoId){
      _rmRef.doc(todoId).delete();
    }


}