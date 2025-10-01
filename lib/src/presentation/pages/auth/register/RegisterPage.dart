import 'package:flutter_application_1/src/presentation/widgets/DefaultButton.dart';
import 'package:flutter_application_1/src/presentation/widgets/DefaultIconBack.dart';
import 'package:flutter_application_1/src/presentation/widgets/DefaultTextField.dart';
import 'package:flutter/material.dart';

import 'package:flutter_application_1/src/presentation/pages/auth/register/RegiterBlocCubit.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  late RegisterBlocCubit _registerBlocCubit;
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _lastnameFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final FocusNode _confirmFocus = FocusNode();
  bool _nameTouched = false;
  bool _lastnameTouched = false;
  bool _emailTouched = false;
  bool _phoneTouched = false;
  bool _passwordTouched = false;
  bool _confirmTouched = false;

  @override
  void initState() {
    super.initState();
    _registerBlocCubit = RegisterBlocCubit();
    _nameFocus.addListener(() { if (_nameFocus.hasFocus) setState(() { _nameTouched = true; }); });
    _lastnameFocus.addListener(() { if (_lastnameFocus.hasFocus) setState(() { _lastnameTouched = true; }); });
    _emailFocus.addListener(() { if (_emailFocus.hasFocus) setState(() { _emailTouched = true; }); });
    _phoneFocus.addListener(() { if (_phoneFocus.hasFocus) setState(() { _phoneTouched = true; }); });
    _passwordFocus.addListener(() { if (_passwordFocus.hasFocus) setState(() { _passwordTouched = true; }); });
    _confirmFocus.addListener(() { if (_confirmFocus.hasFocus) setState(() { _confirmTouched = true; }); });
  }

  @override
  void dispose() {
    _nameFocus.dispose();
    _lastnameFocus.dispose();
    _emailFocus.dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
    _confirmFocus.dispose();
    _registerBlocCubit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              'assets/img/background1.jpg',
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              fit: BoxFit.cover,
              color: Color.fromRGBO(0, 0, 0, 0.7),
              colorBlendMode: BlendMode.darken,
            ),
            Container(
              height: MediaQuery.of(context).size.height * 0.85,
              width: MediaQuery.of(context).size.width * 0.75,
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 0.2),
                borderRadius: BorderRadius.all(Radius.circular(25)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Icon(Icons.person, color: Colors.white, size: 100),
                    Text(
                      'REGISTRO',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerBlocCubit.nameStream,
                        builder: (context, snapshot) {
                          return DefaultTextfield(
                            label: 'Nombre',
                            icon: Icons.person,
                            onChanged: (text) { _registerBlocCubit.changeName(text); },
                            errorText: (_nameFocus.hasFocus || _nameTouched) ? snapshot.error?.toString() : null,
                            focusNode: _nameFocus,
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerBlocCubit.lastnameStream,
                        builder: (context, snapshot) {
                          return DefaultTextfield(
                            label: 'Apellido',
                            icon: Icons.person,
                            onChanged: (text) { _registerBlocCubit.changelasname(text); },
                            errorText: (_lastnameFocus.hasFocus || _lastnameTouched) ? snapshot.error?.toString() : null,
                            focusNode: _lastnameFocus,
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerBlocCubit.emailStream,
                        builder: (context, snapshot) {
                          return DefaultTextfield(
                            label: 'Email',
                            icon: Icons.email,
                            onChanged: (text) { _registerBlocCubit.changeEmail(text); },
                            errorText: (_emailFocus.hasFocus || _emailTouched) ? snapshot.error?.toString() : null,
                            focusNode: _emailFocus,
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerBlocCubit.phoneStream,
                        builder: (context, snapshot) {
                          return DefaultTextfield(
                            label: 'Teléfono',
                            icon: Icons.phone,
                            onChanged: (text) { _registerBlocCubit.changePhone(text); },
                            errorText: (_phoneFocus.hasFocus || _phoneTouched) ? snapshot.error?.toString() : null,
                            focusNode: _phoneFocus,
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerBlocCubit.passwordStream,
                        builder: (context, snapshot) {
                          return DefaultTextfield(
                            label: 'Contraseña',
                            icon: Icons.lock,
                            onChanged: (text) { _registerBlocCubit.changePassword(text); },
                            obscureText: true,
                            errorText: (_passwordFocus.hasFocus || _passwordTouched) ? snapshot.error?.toString() : null,
                            focusNode: _passwordFocus,
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 25, right: 25),
                      child: StreamBuilder(
                        stream: _registerBlocCubit.confirmStream,
                        builder: (context, snapshot) {
                          return DefaultTextfield(
                            label: 'Confirmar contraseña',
                            icon: Icons.lock_clock_outlined,
                            onChanged: (text) { _registerBlocCubit.changeConfirmPassword(text); },
                            obscureText: true,
                            errorText: (_confirmFocus.hasFocus || _confirmTouched) ? snapshot.error?.toString() : null,
                            focusNode: _confirmFocus,
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(left:25, right: 25, top: 15 ),
                      child: Defaultbutton(
                        text: 'Registrarse',
                        color: Colors.cyan,
                        onPressed: (){}
                        ),
                    )
                  ],
                ),
              ),
            ),
           Defaulticonback(left: 75, top: 100),
          ],
        ),
      ),
    );
  }
}