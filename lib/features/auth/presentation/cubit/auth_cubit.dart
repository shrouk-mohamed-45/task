import 'package:app/core/api_exception/exception.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

import '../../../../core/local_db/saved_token.dart';
part 'Auth_cubit_state.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  AuthCubit() : super(AuthInitial());

  Future<void> emailSignUp({
    required String email,
    required String pass,
}) async {
    try {
      emit(EmailSignInLoading());
      final AuthResponse response = await Supabase.instance.client.auth.signUp(
          email: email, password: pass);
      if (response.session != null) {
        await SavedToken.saveToken(
          response.session!.accessToken,
          response.session!.refreshToken,
        );

      }
      //if (res.user != null) {
        emit(EmailSignInSuccess());
      //}
    }catch(e){
      final message = ExceptionHandler.supabaseError(e);
      emit(EmailSignInFailure(error: message));
    }
  }



  GoogleSignInAccount? googleUser;
  Future<AuthResponse> googleSignIn()async{
    emit(GoogleSignInLoading());
    const webClientId= '666540175706-5c43n65d9ta43gecl5pugg9fs15ucdda.apps.googleusercontent.com';

    final GoogleSignIn googleSignIn = GoogleSignIn(
      //clientId:  iosClientId,
      serverClientId:  webClientId,
    );
    final googleUser = await googleSignIn.signIn();
    if(googleUser  == null){
      return AuthResponse();
    }
    final googleAuth = await googleUser!.authentication;
    final accessToken = googleAuth.accessToken;
    final idToken = googleAuth.idToken;

    if(accessToken == null || idToken == null){
      emit(GoogleSignInFailure(error: "access token = null"));
      return AuthResponse();
    }

    AuthResponse response = await Supabase.instance.client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );
    if (response.session != null) {
      await SavedToken.saveToken(
        response.session!.accessToken,
        response.session!.refreshToken,
      );
    }
    emit(GoogleSignInSuccess());
    return response;
  }


  Future<void> signInWithFacebook() async {
      await Supabase.instance.client.auth.signInWithOAuth(
      OAuthProvider.facebook,
      redirectTo: 'devcode://facebook-logins', // Optionally set the redirect link to bring back the user via deeplink.
      authScreenLaunchMode: LaunchMode.externalApplication, // Launch the auth screen in a new webview on mobile.
    );
      final session = Supabase.instance.client.auth.currentSession;

      if (session != null) {
      await SavedToken.saveToken(
       session.accessToken,
        session.refreshToken,
      );
      }
  }
}
