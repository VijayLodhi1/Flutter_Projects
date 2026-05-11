  import 'package:http/http.dart' as http;

  fetchData() async
  {
    http.Response response = await http.get(
      Uri.parse('http://192.168.1.5:5000/google'),
    );
    return response.body;
  }