import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:login/fetchers/profile/domain/use_case/Get_user_profile_use_case.dart';
import 'package:login/fetchers/profile/presentation/bloc/profile_event.dart';
import 'package:login/fetchers/profile/presentation/bloc/profile_state.dart';
import 'package:login/fetchers/profile/domain/use_case/update_profile_use_case.dart';

@injectable
@factoryMethod
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetUserProfileUseCase _getUserProfileUseCase;
  final UpdateProfileUseCase _updateProfileUseCase;

  ProfileBloc(this._getUserProfileUseCase, this._updateProfileUseCase)
      : super(ProfileInitialState()) {
    on<GetProfileEvent>(_getProfile);
    on<UpdateProfileEvent>(_updateProfile);
  }

  Future<void> _getProfile(
      GetProfileEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileLoadingState());
    try {
      final response = await _getUserProfileUseCase.execute();
      emit(ProfileSuccessState(response.user));
    } catch (e) {
      emit(ProfileFailureState('Failed to load profile'));
    }
  }

  Future<void> _updateProfile(
      UpdateProfileEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileUpdateLoadingState());
    try {
      await _updateProfileUseCase.execute(
          name: event.name, email: event.email, phone: event.phone);
      emit(ProfileUpdateSuccessState());
      final response = await _getUserProfileUseCase.execute();
      emit(ProfileSuccessState(response.user));
    } catch (e) {
      emit(ProfileUpdateFailureState('Update failed'));
    }
  }
}
