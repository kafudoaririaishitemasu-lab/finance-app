import 'package:finance_app/login/signIn.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SignUp extends StatelessWidget{

  final _userNameController = TextEditingController();
  final _userPasswordController = TextEditingController();
  final _userEmailController = TextEditingController();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Container(
        color: Colors.white,
        // child: Center(
        padding: EdgeInsets.only(left: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(right: 90),
                child: Text(
                    'Create new Account',
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: 30,),
              Container(
                width: 380,
                height: 60,
                child: TextField(
                  controller: _userNameController,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue,width: 2),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    prefixIcon: Icon(
                      Icons.account_circle_sharp,
                    ),
                    labelText: 'Username',
                    floatingLabelStyle: TextStyle(
                      color: Colors.blue,
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                width: 380,
                height: 60,
                child: TextField(
                  controller: _userEmailController,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue,width: 2),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    prefixIcon: Icon(
                      Icons.alternate_email_outlined,
                    ),
                    labelText: 'E-mail',
                    floatingLabelStyle: TextStyle(
                      color: Colors.blue,
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                margin: EdgeInsets.only(bottom: 20),
                width: 380,
                height: 60,
                child: TextField(
                  obscureText: true,
                  controller: _userPasswordController,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue,width: 2),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    suffixIcon: Icon(
                        Icons.remove_red_eye,
                      ),
                    prefixIcon: Icon(
                      Icons.lock_open,
                    ),
                    labelText: 'Password',
                    floatingLabelStyle: TextStyle(
                      color: Colors.blue,
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                  ),
                ),
              ),
              ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 15,horizontal: 100),
                ),
                child: Text(
                  'Sign up',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                onPressed: (){
                _signUpCredentials(_userNameController.text,
                    _userPasswordController.text,_userEmailController.text);
                WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                _userNameController.clear();
                _userPasswordController.clear();
                _userEmailController.clear();
              },

              ),
              SizedBox(height: 10),
              Text('Or'),
             Row(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 Container(
                   height: 49,
                   child: TextButton.icon(
                     onPressed: (){},
                     icon: Image.asset('assets/images/google.png',height: 24),
                     label: Text(
                       'Facebook',
                       style: TextStyle(color: Colors.black),
                     ),

                   ),
                 ),
                 Container(
                   height: 49,
                   child: TextButton.icon(
                     onPressed: (){},
                     icon: Icon(Icons.facebook,color: Colors.blue,),
                     label: Text(
                       'Facebook',
                     style: TextStyle(
                         color: Colors.black,
                     ),
                   ),
                   ),
                 ),
               ],
             ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 35),
                child: GestureDetector(
                  onTap: () {},
                  child: Row(
                    children: [
                      Text(
                        'Do you already have an account? ',
                      ),
                      TextButton(
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => SignIn()));
                        },
                        child: Text(
                            'Sign In now',
                          style: TextStyle(
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        // ),
      ),
    );
  }
}
void _signUpCredentials(String userName, String userPassWord,
    String userEmail){
  userName = userName.trim();
  userPassWord = userPassWord.trim();
  userPassWord = userPassWord.trim();
  userEmail = userEmail.trim();
  if(userPassWord.isNotEmpty && userName.isNotEmpty && userEmail.isNotEmpty){
    print('Sign Up Credentials : \n Username = $userName '
        ' Password = $userPassWord  E-mail = $userEmail');
  };
}