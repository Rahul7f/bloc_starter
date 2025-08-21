import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/create_user.dart';
import '../../domain/usecases/get_users.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUsers getUsers;
  final CreateUser createUser;

  UserBloc({
    required this.getUsers,
    required this.createUser,
  }) : super(UserInitial()) {
    on<GetUsersEvent>(_onGetUsers);
    on<CreateUserEvent>(_onCreateUser);
  }

  Future<void> _onGetUsers(
      GetUsersEvent event,
      Emitter<UserState> emit,
      ) async {
    emit(UserLoading());

    final result = await getUsers(NoParams());

    result.fold(
          (failure) => emit(UserError(message: _mapFailureToMessage(failure))),
          (users) => emit(UserLoaded(users: users)),
    );
  }

  Future<void> _onCreateUser(
      CreateUserEvent event,
      Emitter<UserState> emit,
      ) async {
    emit(UserLoading());

    final result = await createUser(CreateUserParams(user: event.user));

    result.fold(
          (failure) => emit(UserError(message: _mapFailureToMessage(failure))),
          (user) => emit(UserCreated(user: user)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return (failure as ServerFailure).message;
      case ConnectionFailure:
        return 'No internet connection';
      case CacheFailure:
        return 'Cache error';
      default:
        return 'Unexpected error';
    }
  }
}