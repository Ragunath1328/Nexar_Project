import 'api_client.dart';

class ProfileApi {
  Future getProfile() async {
    return await ApiClient.get("/user/profile");
  }
}
