import 'package:flutter_application_1/src/presentation/pages/auth/login/LoginBlocState.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';


class LoginBlocCubit extends Cubit<LoginBlocState> {
  LoginBlocCubit() : super(LoginInitial());
  //Tipos de datos que vamos a capturar
  final _emailController = BehaviorSubject<String>();
  final _passwordController = BehaviorSubject<String>();
  //lo que vamos a obtener
  Stream<String> get emailStream => _emailController.stream;
  Stream<String> get passwordStream => _passwordController.stream;

  // Validación estándar de email
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}");
    return emailRegex.hasMatch(email);
  }

  //Validación estándar de password
  bool _isValidPassword(String password) {
    return password.length >= 6;
  }

  void changeEmail(String email) {
    if (!_isValidEmail(email)) {
      _emailController.sink.addError(
        'Ingrese un correo electrónico válido',
      );
    } else {
      _emailController.sink.add(email);
    }
  }

  void changePassword(String password) {
    if (!_isValidPassword(password)) {
      _passwordController.sink.addError(
        'La contraseña debe tener al menos 6 caracteres',
      );
    } else {
      _passwordController.sink.add(password);
    }
  }

  //Combinar 2 string
  //Si pasa las dos validaciones anteriores, el formulario es válido
  Stream<bool> get validateForm =>
      Rx.combineLatest2(emailStream, passwordStream, (a, b) => true);

  void dispose() {
    //se ejecuta cuando pasemos a otra pantalla, se reiniciarán ambos valores
    changeEmail('');
    changePassword('');
  }

  void login() {
    print('Email:${_emailController.value}');
    print('Password:${_passwordController.value}');
  }
}
