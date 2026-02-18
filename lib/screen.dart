
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/Add_Todo_screen.dart';
import 'package:todo/provider.dart';
//import 'package:path_provider/path_provider.dart';


import 'Editer_todo.dart';
class showScreen extends StatelessWidget {
  const showScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width=MediaQuery.of(context).size.width;
    final height=MediaQuery.of(context).size.height;
    final todoip=Provider.of<providere>(context,listen: false);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => Addscreen(),));
        },
      ),
      appBar: AppBar(
        title: Text("todo"),
        actions: [
          IconButton(onPressed: (){

            showDialog(useSafeArea: true,
                context: context,
                builder: (context) =>AlertDialog(
              scrollable: true,
                  title: Text('Delete ALL'),
                  content: Text('? Supprimez vous'),
                  actions: [
                    ElevatedButton(onPressed: () async{
                  await todoip.deleteTable();
                      Navigator.pop(context);
                    }, child: Text('yes')),
                    ElevatedButton(onPressed: () {}, child: Text('Nom')),
                  ],
            ));
          }, icon: Icon(Icons.delete_forever_outlined,color:
            Colors.white,))
        ],
        backgroundColor: Colors.grey,
      ),
      body: FutureBuilder(future: Provider.of<providere> (context,listen:false).selectData(),
          builder: (context, snapshot){
            if(snapshot.connectionState==ConnectionState.done){
              return Consumer<providere>(builder: (context, provider, child) {
                return provider.todoItem.isNotEmpty? ListView.builder(
                  itemCount: provider.todoItem.length,
                  itemBuilder: (context, index) {
                  return Dismissible(
                    key: ValueKey(provider.todoItem[index].id),
                    
                    background: 
                    Container(
                      
                      margin: EdgeInsets.all(width*0.02),
                      padding: EdgeInsets.all(width*0.03),
                      decoration:BoxDecoration(color: Colors.green,
                        borderRadius: BorderRadius.circular(width*0.03)
                      ),
                      alignment: Alignment.centerLeft,

                      child: Icon(Icons.edit,color: Colors.white,),
                      height: height*0.02,
                      width: width,
                    ),
                    secondaryBackground: Container(
                      margin: EdgeInsets.all(width*0.02),
                      padding: EdgeInsets.all(width*0.03),
                      width: width,
                      height: height*0.02,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(width*0.03),
                      ),
                      alignment: Alignment.centerRight,
                      child: Icon(Icons.delete_forever_outlined,color:Colors.white),
                    ),
                    confirmDismiss: (DismissDirection direction)async{
                      if(direction==DismissDirection.endToStart){
                        return Navigator.of(context).push(MaterialPageRoute(builder: (context) =>
                        EditerTodo(id: provider.todoItem[index].id,
                            title: provider.todoItem[index].title
                            , description:  provider.todoItem[index].description,
                            date:  provider.todoItem[index].date),));
                      }else{
                        showDialog(useSafeArea: true,
                          context: context,
                          builder: (context) => AlertDialog(
                            scrollable: true,
                            title: Text('Delete'),
                            content: Text('? vous le vous supprimer'),
                            actions: [
                              ElevatedButton(onPressed: () {
                                provider.deleteid(provider.todoItem[index].id
                                );
                                provider.todoItem.remove(provider.todoItem[index]);
                                Navigator.pop(context);
                              }, child: Text('yes')),
                              ElevatedButton(onPressed: () {}, child: Text('Nom')),
                            ],
                          ),
                        );
                      }
                  },
                    child: ListTile(
                      style: ListTileStyle.drawer,
                      title: Text(provider.todoItem[index].title),
                      subtitle: Text(provider.todoItem[index].description),
                      trailing: Text(provider.todoItem[index].date),
                    ),

                  );
                },): Center(
                  child: Text('List is empty',style: TextStyle(
                      color: Colors.black,
                  fontSize: 30),),
                );
              },);
            }
            else{
              return Center(
                child: CircularProgressIndicator(),
              );
            }
          },),

    );
  }
}
