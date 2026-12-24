import 'package:agent_app/features/profile/data/models/user_model.dart';
import 'package:agent_app/features/profile/domain/usecase/edit_user_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'edit_user_state.dart';

class EditUserCubit extends Cubit<EditUserState> {
  EditUserCubit(this.editUserUseCase) : super(EditUserInitial());

  final EditUserUseCase editUserUseCase;

  Future<void> editUser({
    required String userId,
    required String userName,
    required String email,
    required String phoneNumber,
  }) async {
    emit(EditUserLoading());

    final user = UserModel(
      id: userId,
      userName: userName,
      email: email,
      phoneNumber: phoneNumber,
    );

    final result = await editUserUseCase.call(
      param: {'userId': userId, 'user': user},
    );
    if (isClosed) return;

    result.fold(
      (failure) => emit(EditUserError(failure.message.toString())),
      (updatedUser) => emit(EditUserSuccess(updatedUser)),
    );
  }
}