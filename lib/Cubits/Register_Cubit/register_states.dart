class registerInitialState extends registerStates {}

class registerLoadingState extends registerStates {}

class registerSuccessState extends registerStates {}

class registerFailedState extends registerStates {
  final String errMessage;

  registerFailedState({required this.errMessage});
}

abstract class registerStates {}
