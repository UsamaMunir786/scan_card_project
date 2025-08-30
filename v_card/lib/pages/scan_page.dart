import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:v_card/modals/contact_model.dart';
import 'package:v_card/pages/form_page.dart';
import 'package:v_card/utils/constants.dart';

class ScanPage extends StatefulWidget {
  static const String routeName = 'scan';
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  bool isScanOver = false;
  List<String> lines = [];
  String name = '', mobile = '', email = '', address = '', company = '', 
         designation = '', website = '', image = '';
         
  void createContact(){
    final contact = ContactModel(
      name: name, 
      mobile: mobile,
      email: email,
      address: address,
      company: company,
      designation: designation,
      website: website,
      image: image,

      );
      context.goNamed(FormPage.routeName, extra: contact);
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ScanPage'),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: image.isEmpty ? null : InkWell(
            onTap: () => createContact(),
            child: Icon(Icons.arrow_forward)),
        )
      ],
      ),
      body: ListView(
        children: [
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton.icon(
                onPressed: (){
                  getImage(ImageSource.camera);
                }, 
                icon: Icon(Icons.camera),
                label: Text('camera')
                ),
                SizedBox(width: 10,),
              TextButton.icon(
                onPressed: (){
                  getImage(ImageSource.gallery);
                }, 
                icon: Icon(Icons.photo_album),
                label: Text('Gallery')
                ),
            ],
          ),

        if(isScanOver)  Card(
            child: Padding(padding: EdgeInsets.all(8),
             
             child: Column(
              children: [
                DropTargetItem(property: ContactProperties.name, onDrop: getPropertyValue),
                DropTargetItem(property: ContactProperties.email, onDrop: getPropertyValue),
                DropTargetItem(property: ContactProperties.mobile, onDrop: getPropertyValue),
                DropTargetItem(property: ContactProperties.company, onDrop: getPropertyValue),
                DropTargetItem(property: ContactProperties.address, onDrop: getPropertyValue),
                DropTargetItem(property: ContactProperties.designation, onDrop: getPropertyValue),
                DropTargetItem(property: ContactProperties.website, onDrop: getPropertyValue),
                
              ],
             ),
            ),
          ),
        if(isScanOver)  Padding(padding: EdgeInsets.all(14),
          child: hintText(),
          ),
          Wrap(
            children: lines.map((line)=> ListItem(line: line)).toList()
          )
           
        ],
      ),
    );
  }
  
  void getImage(ImageSource source) async{
  final xFile = await  ImagePicker().pickImage(source: source);
  if(xFile != null){
    image = xFile.path;
    EasyLoading.show(status: 'please wait');
    final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
    final recognizedText = await textRecognizer.processImage(InputImage.fromFile(File(xFile.path)));
    EasyLoading.dismiss();
    final tempList = <String>[];
    for(var block in recognizedText.blocks){
      for(var line in block.lines){
        tempList.add(line.text);
      }
    }
    
      setState(() {
        lines = tempList;
        isScanOver = true;
      });
  }
  
  }

  getPropertyValue(String property, String value) {

    switch(property){
      case ContactProperties.name:
      name = value;
      break;
    }
    switch(property){
      case ContactProperties.mobile:
      mobile = value;
      break;
    }
    switch(property){
      case ContactProperties.email:
      email = value;
      break;
    }
    switch(property){
      case ContactProperties.company:
      company = value;
      break;
    }
    switch(property){
      case ContactProperties.designation:
      designation = value;
      break;
    }
    switch(property){
      case ContactProperties.address:
      address = value;
      break;
    }
    switch(property){
      case ContactProperties.website:
      website = value;
      break;
    }
  }

  //
  hintText(){
   return Column(
      children: [
        Text('LongPress and drag each item from the below first and drop about init the apporite box.you can drop multiple items over a single box. ')
      ],
    );
  }
}

class ListItem extends StatelessWidget {
  final String line;
  const ListItem({super.key, required this.line});

  @override
  Widget build(BuildContext context) {
    return LongPressDraggable(
      data: line,
      dragAnchorStrategy: childDragAnchorStrategy,
      feedback: Container(
        key: GlobalKey(),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black54
        ),
        child: Text(
          line,
          style: Theme.of(context)
          .textTheme
          .titleMedium!
          .copyWith(color: Colors.white),
        ),
      ),
      child: Chip(
        label: Text(line)
        ),
    );
  }
}

class DropTargetItem extends StatefulWidget {
  final String property;
  final Function(String, String) onDrop;
  const DropTargetItem({super.key, required this.property, required this.onDrop});

    

  @override
  State<DropTargetItem> createState() => _DropTargetItemState();
}

class _DropTargetItemState extends State<DropTargetItem> {
  String dragItem= '';
  
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: Text(widget.property)
          ),

          Expanded(
            flex: 2,
            child: DragTarget(
              builder: (context, candidateData, rejectedData) => Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: candidateData.isNotEmpty ?  Border.all(color: Colors.red, width: 2) : null
                ),
                child: Row(
                  children: [
                    Expanded(child: Text(dragItem.isEmpty ? 'Drop Here' : dragItem)),
                  if(dragItem.isNotEmpty)  InkWell(
                      onTap: () {
                        setState(() {
                          dragItem = '';
                        });
                      },
                      child: Icon(Icons.clear),
                    ),
                  ],
                ),
              ),
             
             onAccept: (value){
              setState(() {
                if(dragItem.isEmpty){
                  dragItem = value.toString();
                }else{
                     dragItem += '$value';
                }
              });
              widget.onDrop(widget.property, dragItem);
             },

              ),
            ),
      ],
    );
  }
}