import 'package:flutter/material.dart';
import 'package:v_card/db/db_helper.dart';
import 'package:v_card/modals/contact_model.dart';

class ContactProvider extends ChangeNotifier{

  List<ContactModel> contactList = [];
  final db = DbHelper();

  Future<int> insertContact(ContactModel contactModel) async{
    final rowId = await db.insertContact(contactModel);
    contactModel.id = rowId;
    contactList.add(contactModel);
    notifyListeners();
    return rowId;
  }

  Future<void> getAllContacts() async{
    contactList = await db.getAllContacts();
    contactList.forEach((element){
      print( element);
    });
    notifyListeners();
  }

  Future<void> getAllFavoriteContacts() async{
    contactList = await db.getAllContacts();
    notifyListeners();
  }

  Future<int> deleteContact(int id){
    return db.deleteContact(id);
  }

  Future<ContactModel> getContactById(int id) => db.getContactById(id);

  Future<void> updateFavorite(ContactModel contactModel) async{
    final value = contactModel.isFavorite ? 0 : 1;
    await db.updateFavorite(contactModel.id, value);
    final index = contactList.indexOf(contactModel); // find the index in contactlist the favorit item
    contactList[index].isFavorite = !contactList[index].isFavorite;
    notifyListeners();

  } 
}