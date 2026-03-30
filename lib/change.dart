
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
class  counterprovider extends ChangeNotifier {
int _count = 0;


int getvalue() => _count;

void increment (){
  _count++;
  notifyListeners();
}
void decrement(){
  if(_count > 0){
    _count --;
    notifyListeners();
  }

}

}