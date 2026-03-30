import 'package:flutter/cupertino.dart';

class Listmaphandler extends ChangeNotifier {
  List<Map<String , dynamic>> _mdata = [];

  void adddata (Map<String ,dynamic> data ){
  _mdata.add(data);
  notifyListeners();
  }




  List<Map<String, dynamic >>  getdata() => _mdata;


}