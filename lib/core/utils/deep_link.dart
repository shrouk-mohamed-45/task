import 'package:app/config/app_router.dart';
import 'package:app_links/app_links.dart';
import 'package:flutter/cupertino.dart';

void  deepLinks({ required BuildContext context }){
  final appLinks = AppLinks();

  final sub = appLinks.uriLinkStream.listen((uri){
    if(uri.host == 'facebook-logins'){
      Navigator.pushReplacementNamed(context, Routes.layoutScreen);
    }
  });
}