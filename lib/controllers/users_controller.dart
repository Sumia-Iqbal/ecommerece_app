
import 'package:google_lense_2/helpers/constants.dart';

class UsersController {
  Future<String> createUser(String email, String password) async {
    try {
      var response = await supabase
          .from('users')
          .insert({'password': password, 'email': email });
      if (response != null) {
        return "success";
      } else {
        return "Went Something wrong";
      }
    } catch (e) {
      return e.toString();
    }
  }

}
