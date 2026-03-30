import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hrsmanage/Data/Local/DBhelper.dart';

class Notes extends StatefulWidget {
  @override
  State<Notes> createState() => _NotesState();
}

class _NotesState extends State<Notes> {
  var name = TextEditingController();
  var post = TextEditingController();

  bool update = false;

  List<Map<String, dynamic>> note = [];
  dbhelper? dbref;

  @override
  void initState() {
    super.initState();
    dbref = dbhelper.getinstance;
    getnotes();
  }

  void getnotes() async {
    note = (await dbref!.getnotes())!;
    setState(() {});
  }

  void showSheet({bool isUpdate = false, int? id}) {
    if (!isUpdate) {
      name.clear();
      post.clear();
    }

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isUpdate ? 'Update Notes' : 'Add Notes',
                style: TextStyle(fontSize: 22),
              ),
              SizedBox(height: 15),

              TextField(
                controller: name,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Name',
                ),
              ),

              SizedBox(height: 10),

              TextField(
                controller: post,
                maxLines: 4,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Post',
                ),
              ),

              SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        if (name.text.isNotEmpty &&
                            post.text.isNotEmpty) {
                          if (isUpdate) {
                            await dbref!.updateNote(
                              id: id!,
                              name: name.text,
                              post: post.text,
                            );
                          } else {
                            await dbref!.addnotes(
                              name: name.text,
                              post: post.text,
                            );
                          }

                          getnotes();
                          Navigator.pop(context);
                        }
                      },
                      child: Text(isUpdate ? 'Update' : 'Submit'),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('Cancel'),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notes Page"),
        centerTitle: true,
      ),

      body: note.isNotEmpty
          ? ListView.builder(
        itemCount: note.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Text(note[index]['ID'].toString()),
            title: Text(note[index]['Name']),
            subtitle: Text(note[index]['Post']),
            trailing: SizedBox(
              width: 60,
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      name.text = note[index]['Name'];
                      post.text = note[index]['Post'];

                      showSheet(
                        isUpdate: true,
                        id: note[index]['ID'],
                      );
                    },
                    child: Icon(Icons.edit, color: Colors.blue),
                  ),
                  SizedBox(width: 10),
                  InkWell(
                    onTap: () async {
                      await dbref!.deleteNote(id:note[index]['ID']);
                      getnotes();
                    },
                    child: Icon(Icons.delete, color: Colors.red),
                  ),
                ],
              ),
            ),
          );
        },
      )
          : Center(child: Text('No Notes Found')),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showSheet();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}