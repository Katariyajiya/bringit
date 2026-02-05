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
                    onPressed: (){},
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
