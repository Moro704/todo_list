
import 'package:uuid/uuid.dart';

import 'db.heper.dart';
import 'todo_model.dart';
import 'package:flutter/cupertino.dart';

class providere extends ChangeNotifier{
  List<TodoModel>todoItem=[];


  Future<void>selectData()async{
    final dataList=await DBHeper.selectAll(DBHeper.todo);

    todoItem=dataList.map((item) =>
    TodoModel(id: item["id"],
        title: item["title"],
        description: item["description"],
        date: item["date"])).toList();
    notifyListeners();
  }
  Future insertData(String title,String description,String date)async{
    final newTodo=TodoModel(id:const Uuid().v1() ,
        title: title, description: description, date: date);
    todoItem.add(newTodo);
    DBHeper.insert(DBHeper.todo,{
      'id':newTodo.id,
      'title':newTodo.title,
      'description':newTodo.description,
      'data':newTodo.date,
    });
    notifyListeners();
  }
  Future updateTitle(String value,String id)async{
    DBHeper.update(DBHeper.todo, 'title', value, id);
    notifyListeners();
  }
  Future updateDescription(String description,String id)async{
    DBHeper.update(DBHeper.todo, 'description', description, id);
    notifyListeners();
  }
  Future updatedate(String date,String id)async{
    DBHeper.update(DBHeper.todo, 'date', date, id);
    notifyListeners();
  }
  Future deleteid(String id)async{
    DBHeper.deleteid(DBHeper.todo, 'id', id);
    notifyListeners();
  }
  Future deleteTable()async{
    DBHeper.deleteTable(DBHeper.todo);
    todoItem.clear();
  }
}