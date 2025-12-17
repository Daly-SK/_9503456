import 'package:_9503456/Livre.dart';
import 'package:flutter/material.dart';

class Livresdetails extends StatelessWidget {
  const Livresdetails({super.key, required this.contact, required Livre livre});
  final Livre contact;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(contact.nom)),
    );
  }
}
