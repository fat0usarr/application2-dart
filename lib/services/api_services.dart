import 'dart:convert';

import 'package:http/http.dart' as http;
class apiServices {

  static dynamic getData(String url) async{
    try{
      var response = await http.get(Uri.parse(url));

      if(response.statusCode == 200){
        var value = jsonDecode(response.body); //json.decode();
        return value;
    }else{
      throw ("code: ${response.statusCode} Reason :${response.reasonPhrase}");
    }

    }catch(e, stackTrace){
      print("$e $stackTrace");
    }
  }
}
