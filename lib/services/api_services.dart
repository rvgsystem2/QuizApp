import 'dart:convert';
import 'package:http/http.dart' as http;

var aliLink =
    "https://opentdb.com/api.php?amount=20&category=18&type=multiple";

Future<dynamic> getQuizData() async {
  var res = await http.get(Uri.parse(aliLink));

  if (res.statusCode == 200) {
    return jsonDecode(res.body);
  } else {
    throw Exception("Failed to load quiz data");
  }
}
