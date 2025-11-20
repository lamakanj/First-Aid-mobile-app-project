import 'package:flutter/material.dart';
import 'HomeScreen.dart';
import 'user.dart';
import 'RegistrationScreen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);
  @override

  _LoginScreenState createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  void dispose() {
    nameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  void _login() {
    String enteredName = nameController.text.trim();
    String enteredPassword = passwordController.text.trim();


    if (enteredName.isEmpty || enteredPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter both name and password"),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,),
      );
      return;
    }


    final matchedUser = users.firstWhere(
          (user) => user.name == enteredName && user.password == enteredPassword,
      orElse: () => User(name: "", password: ""),
    );

    if (matchedUser.name.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("User not found, please sign up"),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen(name: nameController.text)),
      );
    }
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
            mainAxisSize: MainAxisSize.min,
            children: [

              Flexible(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Image.asset(
                    'assets/loginph.jpg',
                    fit: BoxFit.contain,
                  ),
                ),
              ),


              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Be ready. Stay safe. Help others.',
                    style: TextStyle(fontSize: 20, color: Colors.grey[700]),
                  ),
                ],
              ),


              SizedBox(height: 30),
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
              SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent,
                          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                        ),
                        child: Text(
                          'Login',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,

                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RegistrationScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                    ),
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,

                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );

  }
}

