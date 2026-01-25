import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:story_app_dicoding/core/constant.dart';
import 'package:story_app_dicoding/features/auth/domain/usecases/auth_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthUsecase _authUsecase;

  AuthBloc(this._authUsecase) : super(AuthState.initial()) {
    on<AuthEvent>((event, emit) {});
    on<_CheckSession>((event, emit) async {
      logger.d('masuk check session');
      // final String? checkToken = await readToken();
      final session = await _authUsecase.checkSession();
      if (session == null) {
        emit(AuthState.unatuhorized());
        logger.w('checkSession unatuhorized');
        return;
      }
      emit(AuthState.authorized());
      logger.w('checkSession authorized');
      // await Future.delayed(Duration(seconds: 5));
    });
    // on<_Login>((event, emit) async {
    //   _authUsecase.login(email: event.email, password: event.password);
    // });
    on<_Login>((event, emit) => _onLoginRequest(event, emit));
    on<_Logout>((event, emit) => _logOut(emit));
  }

  Future<void> _onLoginRequest(_Login event, Emitter emit) async {
    logger.d('test masuk onloginrequest ${event.email} ${event.password}');
    try {
      final user = await _authUsecase.login(
        email: event.email,
        password: event.password,
      );
      logger.d('login success');
      emit(_Authorized());
    } catch (e) {
      emit(_Unauthorized());
    }
  }

  Future<void> _logOut(Emitter emit) async {
    await _authUsecase.logout();
    emit(_Unauthorized());
  }
}
