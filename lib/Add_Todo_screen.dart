
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/provider.dart';

class Addscreen extends StatefulWidget {
  const Addscreen({super.key});

  @override
  State<Addscreen> createState() => _AddscreenState();
}

class _AddscreenState extends State<Addscreen> {
  TextEditingController  _titleControllers=TextEditingController();
  TextEditingController _descriptionControllers=TextEditingController();
  TextEditingController _dateControllers=TextEditingController();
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
        title: Text("Add Todo"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: _titleControllers,
            decoration: InputDecoration(hintText: 'Title'),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: _descriptionControllers,
              decoration: InputDecoration(hintText: 'description'),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: _dateControllers,
              decoration: InputDecoration(hintText: 'date'),),
          ),
          ElevatedButton(onPressed:() async{
            await todoProvider.insertData(_titleControllers.text, _descriptionControllers.text
                , _dateControllers.text);
            _titleControllers.clear();
            _descriptionControllers.clear();
            _dateControllers.clear();
            Navigator.pop(context);
          }, child: Text('insert'))
        ]
      ),
    );
  }
}
