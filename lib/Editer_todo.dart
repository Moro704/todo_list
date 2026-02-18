
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/provider.dart';
class EditerTodo extends StatefulWidget {

   EditerTodo({super.key, required this.id,
    required this.title, required this.description, required this.date});
 final String id;
 final String title;
 final String description;
 final String date;
  @override
  State<EditerTodo> createState() => _EditerTodoState();
}

class _EditerTodoState extends State<EditerTodo> {
  TextEditingController  _titleControllers=TextEditingController();
  TextEditingController _descriptionControllers=TextEditingController();
  TextEditingController _dateControllers=TextEditingController();
  @override
  void initState() {
   _titleControllers.text=widget.title;
   _descriptionControllers.text=widget.description;
   _dateControllers.text=widget.date;
    super.initState();
  }
  @override
  void dispose() {
    _titleControllers.dispose();
    _descriptionControllers.dispose();
    _dateControllers.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final todoProvider=Provider.of<providere>(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text('Editer'),
      ),
      body:SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(controller: _titleControllers,
                decoration: InputDecoration(hintText: 'Title'
                    ,floatingLabelBehavior: FloatingLabelBehavior.always
                ),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(controller: _descriptionControllers,
                decoration: InputDecoration(hintText: 'description'
                ,floatingLabelBehavior: FloatingLabelBehavior.always),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(controller: _dateControllers,
                decoration: InputDecoration(hintText: 'date',
                    floatingLabelBehavior: FloatingLabelBehavior.always
                ),),
            ),
            ElevatedButton(onPressed:() async{
              await todoProvider.updateTitle(_titleControllers.text, widget.id);
              await todoProvider.updateDescription(_descriptionControllers.text, widget.id);
              await todoProvider.updatedate(_dateControllers.text, widget.id);
              Navigator.of(context).pop();
            }, child: Text('editer'))
          ],
        ),
      ) ,
    );
  }
}
