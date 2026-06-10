import 'dart:async';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task/page2.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
void main()async {
WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LOGIN PAGE',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  @override
  void initState() {
    FirebaseAnalytics.instance.logEvent(name: "splash_screeen");
    FirebaseAnalytics.instance.setCurrentScreen(
      screenName: "kids_screen_visitedxxxxxx",
    );
    super.initState();
    Timer(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (BuildContext context) => LoginPage()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: Center(
        child: Container(

          child: Image.asset('assests/Images/image2.png'),
        ),
      ),
    );
  }
}
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  Icon checkedBox = Icon(Icons.check_box, color: Colors.black45);
  Icon checkBoxUnchecked = Icon((Icons.check_box_outline_blank));
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  bool flag = false;
  late String _email;
  late String _password;

  @override
  void initState() {
    FirebaseAnalytics.instance.logEvent(name: "login_screen");
    // TODO: implement initState
    super.initState();
    fetchData();
  }
  //save the data

  void setData() async{
    // initialize the shared preference
    final pref = await SharedPreferences.getInstance();
    pref.setString("userName", _emailController.text);
    pref.setString("pswd",_passwordController.text);
    pref.setBool("flag", false);
  }

  //fetch the data
  void fetchData() async{
    final pref = await SharedPreferences.getInstance();
    setState(() {
      _emailController.text = (pref.getString("userName") ?? "");
      _passwordController.text = (pref.getString("pswd") ?? "");
      flag = pref.getBool("flag") ?? false;
    });

  }

  //delete the data
  void deleteData() async{
    final pref = await SharedPreferences.getInstance();
    setState(() {
      pref.remove("userName");
      pref.remove("pswd");
      pref.remove("flag");
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
          backgroundColor: Colors.white12,
            appBar: AppBar(
              leading: IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: (){
                  Navigator.pop(context);
                },
              ),
              title: Center(child: Text('Login Page')
              ),
              backgroundColor: Colors.black,
            ),
            body: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [

                        TextFormField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Please enter your email';
                            } else if (value.length<6) {
                              return 'Please enter a valid email address';
                            }
                            return null;
                          },
                          onSaved: (value) {
                            _email = value!.trim();
                          },
                        ),
                        SizedBox(
                          height: 16,
                        ),
                        TextFormField(
                          controller: _passwordController,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            border: OutlineInputBorder(),
                          ),
                          obscureText: true,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Please enter your password';
                            } else if (value.length < 6) {
                              return 'Password must be at least 6 characters long';
                            }
                            return null;
                          },
                          onSaved: (value) {
                            _password = value!.trim();
                          },
                        ),
                        SizedBox(
                          height: 32,
                        ),
                        Row(
                          children: [
                            IconButton(onPressed: (){
                              flag = !flag;
                              setState(() {
                                if(flag){
                                  setData(); // saving the data
                                }
                                else{
                                  _emailController.text = "";
                                  _passwordController.text = "";
                                  deleteData();
                                }
                              });

                            },
                                icon: flag ? checkedBox : checkBoxUnchecked ),
                            Text("Remember Me")
                          ],
                        ),
                        TextButton(
                            style: ButtonStyle(
                              overlayColor: MaterialStateProperty.all<Color>(
                                  CupertinoColors.secondaryLabel
                              ),
                            ),

                            child: Text('Login' , style: TextStyle(fontSize: 23 , color: Colors.black45) ),

                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                if (_email == 'example@gmail.com' &&
                                    _password == 'password') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (BuildContext context) =>
                                            page2()),
                                  );
                                } else {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (BuildContext context) =>
                                            page2()),
                                  );
                                }
                              }
                            }
                        )
                      ]
                  ),
                )
            )
        )
    );

  }
}

