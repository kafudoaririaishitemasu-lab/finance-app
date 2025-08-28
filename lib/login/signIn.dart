import 'package:finance_app/login/signUp.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../front_page/bottom_navigation_screen.dart';

void main(){
  runApp(myClass());
}
class myClass extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'title',
      debugShowCheckedModeBanner: false,
      home: SignIn(),
    );
  }
}

class SignIn extends StatelessWidget {
  final _userNameController = TextEditingController();
  final _userPasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: Colors.white,
          ),
          margin: EdgeInsets.only(top: 200),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(right: 0),
                  child: Text(
                      'Sign In',
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.w500,
                      color: Colors.blue,
                    ),
                  ),
                ),

                SizedBox(height: 40),
                //username field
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
                //password field
                Container(
                  margin: EdgeInsets.only(bottom: 5),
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
                Container(
                  margin: EdgeInsets.only(bottom: 20),
                  alignment: Alignment.bottomRight,
                  child: TextButton(
                    child: Text(
                      'Forgot Password ?',
                      style: TextStyle(
                        color: Colors.blue,
                      ),
                    ),
                    onPressed: (){

                    },
                  ),
                ),
                //sign in button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(vertical: 15,horizontal: 100),
                  ),
                  child: Text(
                    'Sign In',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                  onPressed: (){
                  _loginCredentials(_userNameController.text, _userPasswordController.text);
                  WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                  _userNameController.clear();
                  _userPasswordController.clear();
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> BottomNavigation()));

                },
                ),
                SizedBox(height: 20),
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
                //sign up text
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 65),
                  child: GestureDetector(
                    onTap: () {},
                    child: Row(
                      children: [
                        Text(
                          "Do you haven't an account? ",
                        ),
                        TextButton(
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => SignUp()));
                            },
                            child: Text(
                              'Sign up now',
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
          ),
        ),
      ),
    );
  }
}

void _loginCredentials(String userName, String userPassWord){
  userName = userName.trim();
  userPassWord = userPassWord.trim();
  if(userPassWord.isNotEmpty && userName.isNotEmpty){
    print('Login Credintals : \n Username = $userName '
        ' Password = $userPassWord');

  };
}

