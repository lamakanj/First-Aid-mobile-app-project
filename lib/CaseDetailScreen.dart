import 'package:flutter/material.dart';
import 'Case.dart';

class CaseDetailScreen extends StatelessWidget {
  final Case caseItem;

  const CaseDetailScreen({Key? key, required this.caseItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[50],
      appBar:  AppBar(
        backgroundColor: Colors.redAccent,
        centerTitle: true,
        title:Center(
          child:Row(children: [
            Icon(Icons.local_hospital, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'FirstAidApp',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ],

          ),
        ),

      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Center(
              child: Image.asset(
                caseItem.image,
                height: 260,
                fit: BoxFit.contain,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "First Aid Steps:",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.redAccent,
              ),
            ),

            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: caseItem.steps.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text(caseItem.steps[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
