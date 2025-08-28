import 'package:flutter/material.dart';

class AccountDetailsScreen extends StatefulWidget {
  @override
  _AccountDetailsScreenState createState() => _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends State<AccountDetailsScreen> {
  final FocusNode _firstNameFocusNode = FocusNode();
  final FocusNode _lastNameFocusNode = FocusNode();
  final FocusNode _usernameFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();

  Color _firstNameLabelColor = Colors.grey;
  Color _lastNameLabelColor = Colors.grey;
  Color _usernameLabelColor = Colors.grey;
  Color _emailLabelColor = Colors.grey;

  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController(text: 'Ayush');
  final _lastNameController = TextEditingController(text: 'Kumar');
  final _usernameController = TextEditingController(text: 'ayush_kumar');
  final _emailController = TextEditingController(text: 'ak124@gmail.com');

  String _selectedGender = 'Male';

  bool _isSaved = false;

  void _onFirstNameFocusChange() {
    setState(() {
      if (_firstNameFocusNode.hasFocus) {
        _firstNameLabelColor = Colors.blue;
      } else {
        _firstNameLabelColor = Colors.grey;
      }
    });
  }

  void _onLastNameFocusChange() {
    setState(() {
      if (_lastNameFocusNode.hasFocus) {
        _lastNameLabelColor = Colors.blue;
      } else {
        _lastNameLabelColor = Colors.grey;
      }
    });
  }

  void _onUsernameFocusChange() {
    setState(() {
      if (_usernameFocusNode.hasFocus) {
        _usernameLabelColor = Colors.blue;
      } else {
        _usernameLabelColor = Colors.grey;
      }
    });
  }

  void _onEmailFocusChange() {
    setState(() {
      if (_emailFocusNode.hasFocus) {
        _emailLabelColor = Colors.blue;
      } else {
        _emailLabelColor = Colors.grey;
      }
    });
  }
  @override
  void initState() {
    super.initState();
    _firstNameFocusNode.addListener(_onFirstNameFocusChange);
    _lastNameFocusNode.addListener(_onLastNameFocusChange);
    _usernameFocusNode.addListener(_onUsernameFocusChange);
    _emailFocusNode.addListener(_onEmailFocusChange);
  }
  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _firstNameFocusNode.removeListener(_onFirstNameFocusChange);
    _lastNameFocusNode.removeListener(_onLastNameFocusChange);
    _usernameFocusNode.removeListener(_onUsernameFocusChange);
    _emailFocusNode.removeListener(_onEmailFocusChange);
    _firstNameFocusNode.dispose();
    _lastNameFocusNode.dispose();
    _usernameFocusNode.dispose();
    _emailFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color(0xFFEEEFF5),
      appBar: AppBar(
        backgroundColor: Colors.blue,
          centerTitle: true,
        title: Text('Account Details'),
        actions: [
          IconButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                setState(() {
                  _isSaved = true;
                });
                Future.delayed(Duration(seconds: 1), () {
                  setState(() {
                    _isSaved = false;
                  });
                });
              }
            },
            icon: _isSaved
                ? Icon(Icons.check, color: Colors.green)
                : Icon(Icons.save),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('PUBLIC PROFILE', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 16.0),
              TextFormField(
                focusNode: _firstNameFocusNode,
                controller: _firstNameController,
                decoration: InputDecoration(
                    labelText: 'First Name',
                  labelStyle: TextStyle(
                    color: _firstNameLabelColor,
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                        style: BorderStyle.solid,color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      style: BorderStyle.solid,color: Colors.blue,
                      width: 2,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your first name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              TextFormField(
                focusNode: _lastNameFocusNode,
                controller: _lastNameController,
                decoration: InputDecoration(
                    labelText: 'Last Name',
                  labelStyle: TextStyle(
                    color: _lastNameLabelColor,
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                        style: BorderStyle.solid,color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      style: BorderStyle.solid,color: Colors.blue,
                      width: 2,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your last name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              TextFormField(
                focusNode: _usernameFocusNode,
                controller: _usernameController,
                decoration: InputDecoration(
                    labelText: 'Username',
                  labelStyle: TextStyle(
                    color: _usernameLabelColor,
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                        style: BorderStyle.solid,color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                      style: BorderStyle.solid,color: Colors.blue,
                      width: 2,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a username';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              Row(
                children: [
                  Text('Gender:'),
                  SizedBox(width: 16.0),
                  Theme(
                    data: Theme.of(context).copyWith(
                      radioTheme: RadioThemeData(
                        fillColor: MaterialStateProperty.all(Colors.blue), // color for selected radio button
                      ),
                    ),
                    child: Radio(
                      value: 'Male',
                      groupValue: _selectedGender,
                      onChanged: (value) {
                        setState(() {
                          _selectedGender = value as String;
                        });
                      },
                    ),
                  ),
                  Text('Male'),
                  SizedBox(width: 16.0),
                  Theme(
                    data: Theme.of(context).copyWith(
                      radioTheme: RadioThemeData(
                        fillColor: MaterialStateProperty.all(Colors.blue), // color for selected radio button
                      ),
                    ),
                    child: Radio(
                      value: 'Female',
                      groupValue: _selectedGender,
                      onChanged: (value) {
                        setState(() {
                          _selectedGender = value as String;
                        });
                      },
                    ),
                  ),
                  Text('Female'),
                ],
              ),
              SizedBox(height: 16.0),
              Text('PRIVATE DETAILS', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 16.0),
              TextFormField(
                focusNode: _emailFocusNode,
                controller: _emailController,
                decoration: InputDecoration(
                    labelText: 'E-mail Address',
                  labelStyle: TextStyle(
                    color: _emailLabelColor,
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                        style: BorderStyle.solid,color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                        style: BorderStyle.solid,color: Colors.blue,
                      width: 2,
                    ),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a valid email address';
                  }
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}