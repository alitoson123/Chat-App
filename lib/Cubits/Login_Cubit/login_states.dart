class loginInitialState extends loginStates {}

class loginLoadingState extends loginStates {}

class loginSuccessState extends loginStates {}

class loginFailedState extends loginStates {
  final String errMessage;

  loginFailedState({required this.errMessage});

}

abstract class loginStates {}
