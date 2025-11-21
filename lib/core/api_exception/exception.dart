import 'package:supabase_flutter/supabase_flutter.dart';

class ExceptionHandler{
  static String supabaseError(e) {
if (e is AuthException) return e.message;
if (e is AuthApiException) return e.message;
if (e is AuthWeakPasswordException) return e.message;

return e.toString();
}}