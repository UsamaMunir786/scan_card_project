import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:v_card/providers/contact_provider.dart';
import 'package:v_card/utils/helper_function.dart';

class ContactDetailPage extends StatefulWidget {
  static const String routeName = 'detail';

  final int id;
  const ContactDetailPage({super.key, required this.id});

  @override
  State<ContactDetailPage> createState() => _ContactDetailPageState();
}

class _ContactDetailPageState extends State<ContactDetailPage> {
  late int id;

  @override
  void initState(){

    id = widget.id;
    print(id);

    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detaile'),
      ),
      body: Consumer<ContactProvider>(
        builder: (context, provider, child) => FutureBuilder(
          future: provider.getContactById(id), 
          builder: (context, snapshot){
            if(snapshot.hasData){
              final contact = snapshot.data!;
              return ListView(
                padding: EdgeInsets.all(8),
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(File(contact.image), width: double.infinity, height: 250, fit: BoxFit.fill,)),

                    ListTile(
                      title: Text(contact.mobile),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min, //other wise cover all row
                        children: [
                          IconButton(
                            onPressed: (){
                              callContact(contact.mobile);
                            }, 
                            icon: Icon(Icons.phone),
                            ),
                          IconButton(
                            onPressed: (){
                              smsContact(contact.mobile);
                            }, 
                            icon: Icon(Icons.sms),
                            ),
                        ],
                      ),
                    ),
                    ListTile(
                      title: Text(contact.email),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min, //other wise cover all row
                        children: [
                          IconButton(
                            onPressed: (){
                              emailContact(contact.email);
                            }, 
                            icon: Icon(Icons.email),
                            ),
                          
                        ],
                      ),
                    ),
                    ListTile(
                      title: Text(contact.address),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min, //other wise cover all row
                        children: [
                          IconButton(
                            onPressed: (){
                              mapContact(contact.address);
                            }, 
                            icon: Icon(Icons.map),
                            ),
                          
                        ],
                      ),
                    ),
                    ListTile(
                      title: Text(contact.website),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min, //other wise cover all row
                        children: [
                          IconButton(
                            onPressed: (){
                              webContact(contact.website);
                            }, 
                            icon: Icon(Icons.web_sharp),
                            ),
                          
                        ],
                      ),
                    ),
                ],
                
            );
            }
            if(snapshot.hasError){
              return Center(child: Text('Faield to fetch!'),);
            }
            return Center(child: Text('Please wait'));
            
          }),
      
      ),
    );
  }
  
  void callContact(String mobile) async{
     final url = 'tel:$mobile';
     if(await canLaunchUrlString(url)){
      await launchUrlString(url);
     }
     else{
      showMsg(context, 'cannot perform this task');
     }
  }
  
  void smsContact(String mobile) async{
    final url = 'sms:$mobile';
     if(await canLaunchUrlString(url)){
      await launchUrlString(url);
     }
     else{
      showMsg(context, 'cannot perform this task');
     }
  }
  
  void emailContact(String email) async{
    final url = 'mailto:$email';
     if(await canLaunchUrlString(url)){
      await launchUrlString(url);
     }
     else{
      showMsg(context, 'cannot perform this task');
     }
  }
  
  void mapContact(String address) async{
    String url = '';
    if(Platform.isAndroid){
      url = 'geo:0,0?q=$address';
    }
    if(await canLaunchUrlString(url)){
      await launchUrlString(url);
    }
    else{
      showMsg(context, 'could not perform this operation');
    }
  }
  
  void webContact(String website) async{
      final url = 'https:$website';
     if(await canLaunchUrlString(url)){
      await launchUrlString(url);
     }
     else{
      showMsg(context, 'cannot perform this task');
     }
  }
}