import 'dart:io';
import 'package:path_provider/path_provider.dart';

class FileHelper {
  
  static Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/users.txt');
    print(file);
    return file;
  }


 
  static Future<void> addUser(String username, String password) async {
    final file = await _getFile();
    if (!await file.exists()) {
      await file.create();
    }
    
    await file.writeAsString('$username,$password\n', mode: FileMode.append);
  }

  
  static Future<List<Map<String, String>>> readUsers() async {
    final file = await _getFile();
    if (!await file.exists()) return [];

    final lines = await file.readAsLines();
    List<Map<String, String>> users = [];

    for (var line in lines) {
      line = line.trim();
      if (line.isEmpty) continue;
      final parts = line.split(',');
      if (parts.length == 2) {
        final username = parts[0].trim();
        final password = parts[1].trim();
        if (username.isNotEmpty && password.isNotEmpty) {
          users.add({'username': username, 'password': password});
        }
      }
    }
    return users;
  }

 
  static Future<bool> login(String username, String password) async {
    final users = await readUsers();
    for (var user in users) {
      if (user['username'] == username && user['password'] == password) {
        return true; 
      }
    }
    return false; 
  }
}
