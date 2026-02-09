import 'package:bringit/db_services/model/remainder.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../services/db_services.dart';

class Datashowpage extends StatefulWidget {
  const Datashowpage({super.key});

  @override
  State<Datashowpage> createState() => _DatashowpageState();
}

class _DatashowpageState extends State<Datashowpage> {
  DbServices _databaseService=DbServices();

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
                  Remainder remainder = todos[index].data();
                  String todoId = todos[index].id;
                  return Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 10),
                      child: ListTile(
                          tileColor: Theme.of(context).colorScheme.primaryContainer,
                          title: Text(remainder.title),
                          subtitle: Text(DateFormat("dd-MM-yyyy h:mm a")
                              .format(remainder.notify_after.toDate(),
                          )
                          ),
                          trailing: Checkbox(
                              value: remainder.active,
                              onChanged: (value){
                                Remainder updatedTodo = remainder.copyWith(
                                    active: !remainder.active,
                                     notify_after: Timestamp.now()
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
                  Remainder todo = Remainder(
                      title: _textcontroller.text,
                      active: true,
                      notify_after: Timestamp.now(),
                      location: GeoPoint(0.0,0.0),
                       triggered: false,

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

