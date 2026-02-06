import 'package:bringit/services/location_permission_handler.dart';
import 'package:bringit/services/set_Location.dart';
import 'package:flutter/material.dart';

class SearchLocation extends StatefulWidget {
  const SearchLocation({super.key});

  @override
  State<SearchLocation> createState() => _SearchLocationState();
}

class _SearchLocationState extends State<SearchLocation> {
  TextEditingController _searchBar = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Location")),
        backgroundColor: Colors.grey.shade400,
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 20,left: 20,right: 20),
        child: Column(
          children: [
            TextField(
              controller: _searchBar,
              decoration: InputDecoration(
                hintText: "Search Place"
              ),
              onChanged: (String value){
                print(value.toString());
                setState(() {

                });
              },
            ),
            Visibility(
              visible: _searchBar.text.isEmpty?false:true,
              child: Expanded(
                child: ListView.builder(
                    itemCount: 5,
                    itemBuilder: (context,index){
                      return ListTile(
                         leading: Icon(Icons.location_on),
                          title: Text("Place"),
                      );
                    }),
              ),
            ),
            Visibility(
              visible: _searchBar.text.isEmpty?true:false,
              child: Container(
                margin: EdgeInsets.only(top: 20,),
                child: ElevatedButton(
                    onPressed: (){
                      determinePosition().then((value){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>SetLocation(lat: value.latitude,lng: value.longitude,)));
                      }).onError((error,stackTrace){
                        print("LOCATION ERROR : ${error.toString()}");
                      });
                    },
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.my_location,color: Colors.black,),
                          Text("CurrentLocation",)
                        ],
                      ),
                    )),
              ),
            )
          ],
        ),
      ),
    );
  }
}
