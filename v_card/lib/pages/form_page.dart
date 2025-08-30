import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:v_card/modals/contact_model.dart';
import 'package:v_card/pages/home_page.dart';
import 'package:v_card/providers/contact_provider.dart';
import 'package:v_card/utils/constants.dart';
import 'package:v_card/utils/helper_function.dart';

class FormPage extends StatefulWidget {
  static const String routeName = 'form';
  final ContactModel contactModel;
  const FormPage({super.key, required this.contactModel});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final companyController = TextEditingController();
  final designationController = TextEditingController();
  final webController = TextEditingController();

 // init state
 @override
 void initState(){
  super.initState();
  nameController.text = widget.contactModel.name;
  mobileController.text = widget.contactModel.mobile;
  emailController.text = widget.contactModel.email;
  addressController.text = widget.contactModel.address;
  companyController.text = widget.contactModel.company;
  designationController.text = widget.contactModel.designation;
  webController.text = widget.contactModel.website;
 }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.contactModel.name),
        actions: [
          IconButton(
            onPressed: saveMethod, 
            icon: Icon(Icons.save)
            )
        ],
      ),

      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(14),
          children: [
             TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Contact Name',

              ),
              validator: (value){
                  if(value == null || value.isEmpty){
                    return errorMsg;
                  }
                  return null;
              },
             ),
             TextFormField(
              controller: mobileController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                
                labelText: 'Mobile Number',

              ),
              validator: (value){
                  if(value == null || value.isEmpty){
                    return errorMsg;
                  }
                  return null;
              },
             ),
             TextFormField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',

              ),
              validator: (value){
                  if(value == null || value.isEmpty){
                    return errorMsg;
                  }
                  return null;
              },
             ),
             TextFormField(
              controller: addressController,
              decoration: InputDecoration(
                labelText: 'address',

              ),
              validator: (value){
                  
                  return null;
              },
             ),
             TextFormField(
              controller: companyController,
              decoration: InputDecoration(
                labelText: 'company',

              ),
              validator: (value){
                  
                  return null;
              },
             ),
             TextFormField(
              controller: designationController,
              decoration: InputDecoration(
                labelText: 'designation',

              ),
              validator: (value){
                  
                  return null;
              },
             ),
             TextFormField(
              controller: webController,
              decoration: InputDecoration(
                labelText: 'website',

              ),
              validator: (value){
                  
                  return null;
              },
             ),
          ],
        )
       ),
    );

  }

  @override
  void dispose(){
    super.dispose();
    nameController.dispose();
    mobileController.dispose();
    emailController.dispose();
    companyController.dispose();
    designationController.dispose();
    addressController.dispose();
    webController.dispose();
  }

  void saveMethod() {
    if(_formKey.currentState!.validate()){
        widget.contactModel.name = nameController.text;
        widget.contactModel.mobile = mobileController.text;
        widget.contactModel.email = emailController.text;
        widget.contactModel.address = addressController.text;
        widget.contactModel.company = companyController.text;
        widget.contactModel.designation = designationController.text;
        widget.contactModel.website = webController.text;
        // print(widget.contactModel);
    

    Provider.of<ContactProvider>(context, listen: false)
    .insertContact(widget.contactModel)
    .then((value){
          if(value>0){
            showMsg(context, 'Saved');

            context.goNamed(HomePage.routeName);
          }
    })
    .catchError((error){
           showMsg(context, 'Failed to Saved');
    });
    }
  }
}