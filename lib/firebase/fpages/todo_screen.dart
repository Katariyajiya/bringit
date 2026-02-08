import 'package:bringit/firebase/fservices/database_services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../fmodel/todo.dart';
import 'package:intl/intl.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  DatabaseService _databaseService=DatabaseService();

  final TextEditingController _textcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("Todo"),
        backgroundColor: Colors.blue,
      ),
      body: _buildUI(),
      floatingActionButton: FloatingActionButton(
          onPressed:_displayTextInputDialog,
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: Icon(Icons.add,color: Colors.white,),
      ),
    );
  }
  Widget _buildUI(){
    return SafeArea(
        child: Column(
          children: [
            _messageListView(),
          ],));
  }

  Widget _messageListView(){
    return SizedBox(
      height: MediaQuery.sizeOf(context).height*0.80,
      width: MediaQuery.sizeOf(context).width,
      child: StreamBuilder(
          stream: _databaseService.getTodos(),
          builder: (context,snapshot){
            List todos = snapshot.data?.docs ?? [];
            if(todos.isEmpty){
              return Center(
                child: Text("Add a todo!"),
              );
            }
            print(todos);
            return ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context,index){
                  Todo todo = todos[index].data();
                  String todoId = todos[index].id;
              return Padding(
              padding: EdgeInsets.symmetric(
              vertical: 10,
            horizontal: 10),
            child: ListTile(
              tileColor: Theme.of(context).colorScheme.primaryContainer,
              title: Text(todo.Task),
              subtitle: Text(DateFormat("dd-MM-yyyy h:mm a")
                  .format(todo.UpdatedOn.toDate(),)),
              trailing: Checkbox(
                  value: todo.IsDone,
                  onChanged: (value){
                    Todo updatedTodo = todo.copyWith(
                      IsDone: !todo.IsDone,
                      UpdatedOn: Timestamp.now()
                    );
                    _databaseService.updateTodo(todoId,updatedTodo);
                  }),
              onLongPress: (){
                _databaseService.deleteTodo(todoId);
              }
            ));
            });
          }),
    );
  }

  void _displayTextInputDialog() async{
     return showDialog(
         context: context,
         builder: (context){
            return AlertDialog(
              title: const Text("Add a todo"),
              content: TextField(
                controller: _textcontroller,
                decoration: InputDecoration(hintText: "Todo..."),
              ),
              actions: <Widget>[
                MaterialButton(
                  color: Theme.of(context).colorScheme.primary,
                  textColor: Colors.white,
                  child: Text('ok'),
                  onPressed: (){
                    Todo todo = Todo(
                        Task: _textcontroller.text,
                        IsDone: false,
                        CreatedOn: Timestamp.now(),
                        UpdatedOn: Timestamp.now()
                    );
                    _databaseService.addTodo(todo);
                    Navigator.pop(context);
                    _textcontroller.clear();
                  },
                )
              ],
            );
         });
  }
}
