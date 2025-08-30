import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:v_card/pages/contact_detail_page.dart';
import 'package:v_card/providers/contact_provider.dart';

class HomePage extends StatefulWidget {

  static const String routeName = '/'; 
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

 @override
 void didChangeDependencies(){
  super.didChangeDependencies();

  Provider.of<ContactProvider>(context, listen: false).getAllContacts();
 }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('contact'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          context.go('/scan');
        },
        shape: CircleBorder(),
        child: Icon(Icons.add),
        ),
        bottomNavigationBar: BottomAppBar(
          padding: EdgeInsets.zero,
          shape: CircularNotchedRectangle(),
          notchMargin: 10,
          clipBehavior: Clip.antiAlias,
          child: BottomNavigationBar(
            onTap: (value) {
              setState(() {
                selectedIndex = value;
              });
              _fetchData();
            },
            currentIndex: selectedIndex,
            backgroundColor: Colors.blue[100],
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: ''
                ),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite),
                label: ''
                ),
            ]
            ),

        ),

        body: Consumer<ContactProvider>(
          builder: (context, provider, child) => ListView.builder(
            itemCount: provider.contactList.length,
            itemBuilder: (context, index){
              final contact = provider.contactList[index];

              return Dismissible(
                key: UniqueKey(),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 20),
                  color: Colors.red,
                  child: Icon(Icons.delete, color: Colors.white,),
                ),
                confirmDismiss: _showConfirmationDialog,
                onDismissed: (direction) async{
                  await provider.deleteContact(contact.id);
                },
                child: ListTile(
                  onTap: () => context.goNamed(ContactDetailPage.routeName, extra: contact.id),
                  leading: CircleAvatar(child: Text(contact.id.toString()),),
                  title: Text(contact.name),
                  trailing: IconButton(
                    onPressed: (){
                      provider.updateFavorite(contact);
                    }, 
                    icon: Icon(contact.isFavorite ? Icons.favorite : Icons.favorite_border)
                    ),
                ),
              );
            }
            )
          ),
    );
  }
  
  Future<bool?> _showConfirmationDialog(DismissDirection direction) {

     return showDialog(context: context, builder: (context)=> AlertDialog(
      title: Text('Delete Contact'),
      content: Text('Are you shure to delete this content?'),
      actions: [
        OutlinedButton(
          onPressed: (){
            context.pop(false);
          }, 
          child: Text('No') 
          ),
          OutlinedButton(
          onPressed: (){
            context.pop(true);
          }, 
          child: Text('Yes')
          ),
      ],
     ));
  }
  
  void _fetchData() {

    switch (selectedIndex){
      case 0:
      Provider.of<ContactProvider>(context, listen: false).getAllContacts();
      break;

      case 1:
      Provider.of<ContactProvider>(context, listen: false).getAllFavoriteContacts();
      break;
    }
  }
  
  
}