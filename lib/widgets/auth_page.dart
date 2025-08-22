import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:ppp/SignIn.dart';
import 'package:ppp/login.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isLogin = true;
  @override
  Widget build(BuildContext context) => isLogin
  ? Login(onClickedSignUp: toogle)
  : Register(onClickedSignUp: toogle);

void toogle() => setState(() =>   isLogin = !isLogin);
}
