import 'package:flutter_application_1/src/presentation/pages/auth/login/LoginBlocCubit.dart';
import 'package:flutter_application_1/src/presentation/pages/auth/register/RegiterBlocCubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

List<BlocProvider>blockProviders=[
  BlocProvider<LoginBlocCubit>(create: (context)=>LoginBlocCubit()),
  BlocProvider<RegisterBlocCubit>(create: (context)=>RegisterBlocCubit()),
];
