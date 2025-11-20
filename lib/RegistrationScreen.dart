import 'package:flutter/material.dart';
import 'HomeScreen.dart';
import 'user.dart';
import 'LoginScreen.dart';
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({Key? key}) : super(key: key);

  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}
class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  int? selectedAge;
  String? selectedGender;

  List<int> ageOptions = [
    18, 19, 20, 21, 22, 23, 24, 25,
    26, 27, 28, 29, 30, 31, 32, 33,
    34, 35, 36, 37, 38, 39, 40,41,42,43,
    44,45,46,47,48,49,50
  ];

  @override
  void dispose() {
    nameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[50],
      appBar: AppBar(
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
      body: Center(
        child: Column(
         children: [
           SizedBox(height: 20),
           Row(
             mainAxisSize: MainAxisSize.min,
             children: [
               Icon(
                 Icons.medical_services,
                 size: 150,
                 color: Colors.redAccent,
               ),
             ],
           ),
           SizedBox(height: 20),

           Text(
             'Your safety starts here !',
             style: TextStyle(
               fontSize: 28,
               fontWeight: FontWeight.w600,
               color: Colors.grey[700],
               letterSpacing: 1.2,
             ),
             textAlign: TextAlign.center,
           ),



           SizedBox(height: 70),


           Row(
             mainAxisSize: MainAxisSize.min,
             children: [
               Icon(Icons.person, size: 30, color: Colors.grey),
               SizedBox(width: 10),
               SizedBox(
                 width: 250,
                 child: TextField(
                   controller: nameController,
                   decoration: InputDecoration(
                     hintText: 'Enter your name',
                     border: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(12),
                     ),
                   ),
                 ),
               ),
             ],
           ),
           SizedBox(height: 20),
           Row(
             mainAxisSize: MainAxisSize.min,
             children: [
               Icon(Icons.lock, size: 30, color: Colors.grey),
               SizedBox(width: 10),
               SizedBox(
                 width: 250,
                 child: TextField(
                   controller: passwordController,
                   decoration: InputDecoration(
                     hintText: 'Enter your password',
                     border: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(12),
                     ),
                   ),
                 ),
               ),
             ],
           ),
           SizedBox(height: 20),
           Row(
             mainAxisSize: MainAxisSize.min,
             children: [
               Icon(Icons.cake, size: 30, color: Colors.grey),
               SizedBox(width: 10),
               SizedBox(
                 width: 250,
                 child: DropdownButtonFormField<int>(
                   value: selectedAge,
                   decoration: InputDecoration(
                     hintText: 'Select your age',
                     border: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(12),
                     ),
                   ),
                   items: ageOptions.map((age) {
                     return DropdownMenuItem(
                       value: age,
                       child: Text(age.toString()),
                     );
                   }).toList(),
                   onChanged: (value) {
                     setState(() {
                       selectedAge = value;
                     });
                   },
                 ),
               ),
             ],
           ),
           SizedBox(height: 20),

           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Icon(Icons.wc, size: 30, color: Colors.grey),
               SizedBox(width: 10),
               Row(
                 children: [
                   Radio<String>(
                     value: 'Male',
                     groupValue: selectedGender,
                     onChanged: (value) {
                       setState(() {
                         selectedGender = value;
                       });
                     },
                   ),
                   Text('Male'),
                   SizedBox(width: 20),
                   Radio<String>(
                     value: 'Female',
                     groupValue: selectedGender,
                     onChanged: (value) {
                       setState(() {
                         selectedGender = value;
                       });
                     },
                   ),
                   Text('Female'),
                 ],
               ),
             ],
           ),
           SizedBox(height: 30),
           ElevatedButton(
             onPressed: () {
               if (nameController.text.isNotEmpty &&
                   passwordController.text.isNotEmpty &&
                   selectedAge != null &&
                   selectedGender != null) {


                 final existingUser = users.firstWhere(
                       (u) => u.name == nameController.text && u.password == passwordController.text,
                   orElse: () => User(name: "", password: ""),
                 );

                 if (existingUser.name.isNotEmpty) {

                   ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                       content: Text("This user already exists!"),
                       backgroundColor: Colors.green,
                       behavior: SnackBarBehavior.floating,
                     ),
                   );
                 } else {

                   users.add(User(
                     name: nameController.text,
                     password: passwordController.text,
                   ));

                   Navigator.push(
                     context,
                     MaterialPageRoute(builder: (context) => HomeScreen(name: nameController.text)),
                   );
                 }
               } else {
                 ScaffoldMessenger.of(context).showSnackBar(
                   SnackBar(
                     content: Text("Please fill all fields"),
                     backgroundColor: Colors.green,
                     behavior: SnackBarBehavior.floating,
                   ),
                 );
               }
             },
             style: ElevatedButton.styleFrom(
               backgroundColor: Colors.redAccent,
               padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
             ),
             child: Text(
               "Sign Up",
               style: TextStyle(
                 fontSize: 18,
                 fontWeight: FontWeight.bold,
                 color: Colors.white,

               ),
             ),
           ),




         ],
        ),
      ),
    );
  }
}
