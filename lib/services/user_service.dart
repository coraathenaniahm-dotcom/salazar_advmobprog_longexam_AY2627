import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';
import '../models/user.dart';

class UserService {
  User? _currentUser;

  User? get currentUser => _currentUser;

  Future<List<User>> getUsers({int limit = 30, int skip = 0}) async {
    final response = await http.get(
      Uri.parse('$host/users?limit=$limit&skip=$skip'),
    );
    _ensureSuccess(response, 'load users');
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final users = data['users'] as List<dynamic>? ?? const [];
    return users.map((user) => User.fromJson(user)).toList();
  }

  Future<User> login(String username, String password) async {
    // Check if the user registered on this device.
    final preferences = await SharedPreferences.getInstance();
    final localPassword = preferences.getString('localPassword');
    final localUsername = preferences.getString('localUsername');
    final localEmail = preferences.getString('localEmail');
    final isLocalLogin = (username == localUsername || username == localEmail) &&
        password == localPassword;

    if (isLocalLogin) {
      final savedUser = preferences.getString('user');
      if (savedUser != null) {
        _currentUser = User.fromJson(jsonDecode(savedUser));
        return _currentUser!;
      }
    }

    // Otherwise, log in with the DummyJSON API.
    final response = await http.post(
      Uri.parse('$host/user/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
        'expiresInMins': 30,
      }),
    );
    _ensureSuccess(response, 'authenticate user');
    final user = User.fromJson(jsonDecode(response.body));
    await _saveUser(user);
    _currentUser = user;
    return user;
  }

  Future<User> registerLocal({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
  }) async {
    // Save the new account on this device.
    final user = User(
      id: DateTime.now().millisecondsSinceEpoch,
      username: username,
      firstName: firstName,
      lastName: lastName,
      email: email,
      image: '',
    );
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString('localUsername', username);
    await preferences.setString('localEmail', email);
    await preferences.setString('localPassword', password);
    await preferences.setString('user', jsonEncode(user.toJson()));
    _currentUser = user;
    return user;
  }

  Future<User> getCurrentUser() async {
    final preferences = await SharedPreferences.getInstance();
    final accessToken = preferences.getString('accessToken');
    if (accessToken == null || accessToken.isEmpty) {
      throw Exception('No saved login session');
    }

    final response = await http.get(
      Uri.parse('$host/user/me'),
      headers: {'Authorization': 'Bearer $accessToken'},
    );
    _ensureSuccess(response, 'load current user');
    final user = User.fromJson(jsonDecode(response.body));
    _currentUser = user;
    return user;
  }

  Future<User> getUser(int userId) async {
    final response = await http.get(Uri.parse('$host/users/$userId'));
    _ensureSuccess(response, 'load user');
    return User.fromJson(jsonDecode(response.body));
  }

  Future<List<User>> searchUsers(String query) async {
    final uri = Uri.parse('$host/users/search').replace(
      queryParameters: {'q': query},
    );
    final response = await http.get(uri);
    _ensureSuccess(response, 'search users');
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final users = data['users'] as List<dynamic>? ?? const [];
    return users.map((user) => User.fromJson(user)).toList();
  }

  Future<List<User>> filterUsers(
    String key,
    String value, {
    int? limit,
    int? skip,
    List<String>? select,
  }) async {
    final query = <String, String>{
      'key': key,
      'value': value,
      if (limit != null) 'limit': '$limit',
      if (skip != null) 'skip': '$skip',
      if (select != null) 'select': select.join(','),
    };
    final response = await http.get(
      Uri.parse('$host/users/filter').replace(queryParameters: query),
    );
    _ensureSuccess(response, 'filter users');
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final users = data['users'] as List<dynamic>? ?? const [];
    return users.map((user) => User.fromJson(user)).toList();
  }

  Future<List<User>> getUsersSorted({
    String sortBy = 'firstName',
    String order = 'asc',
    int? limit,
    int? skip,
    List<String>? select,
  }) async {
    final query = <String, String>{
      'sortBy': sortBy,
      'order': order,
      if (limit != null) 'limit': '$limit',
      if (skip != null) 'skip': '$skip',
      if (select != null) 'select': select.join(','),
    };
    final response = await http.get(
      Uri.parse('$host/users').replace(queryParameters: query),
    );
    _ensureSuccess(response, 'load sorted users');
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final users = data['users'] as List<dynamic>? ?? const [];
    return users.map((user) => User.fromJson(user)).toList();
  }

  Future<Map<String, dynamic>> getUserCarts(int userId) {
    return _getMap('$host/users/$userId/carts', 'load user carts');
  }

  Future<Map<String, dynamic>> getUserPosts(int userId) {
    return _getMap('$host/users/$userId/posts', 'load user posts');
  }

  Future<Map<String, dynamic>> getUserTodos(int userId) {
    return _getMap('$host/users/$userId/todos', 'load user todos');
  }

  Future<User> addUser(Map<String, dynamic> userData) async {
    final response = await http.post(
      Uri.parse('$host/users/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(userData),
    );
    _ensureSuccess(response, 'add user');
    return User.fromJson(jsonDecode(response.body));
  }

  Future<User> updateUser(int userId, Map<String, dynamic> changes) async {
    final response = await http.put(
      Uri.parse('$host/users/$userId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(changes),
    );
    _ensureSuccess(response, 'update user');
    return User.fromJson(jsonDecode(response.body));
  }

  Future<User> deleteUser(int userId) async {
    final response = await http.delete(Uri.parse('$host/users/$userId'));
    _ensureSuccess(response, 'delete user');
    return User.fromJson(jsonDecode(response.body));
  }

  Future<bool> hasSavedSession() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.containsKey('user');
  }

  Future<User?> restoreSavedUser() async {
    // Read the saved user when the app starts.
    final preferences = await SharedPreferences.getInstance();
    final savedUser = preferences.getString('user');
    if (savedUser == null) {
      return null;
    }

    _currentUser = User.fromJson(jsonDecode(savedUser));
    return _currentUser;
  }

  Future<int> getSavedUserId() async {
    final user = await restoreSavedUser();
    return user?.id ?? 1;
  }

  Future<void> _saveUser(User user) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString('user', jsonEncode(user.toJson()));
    if (user.accessToken != null) {
      await preferences.setString('accessToken', user.accessToken!);
    }
  }

  Future<void> signOut() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove('user');
    await preferences.remove('accessToken');
    _currentUser = null;
  }

  void _ensureSuccess(http.Response response, String action) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Failed to $action (${response.statusCode})');
    }
  }

  Future<Map<String, dynamic>> _getMap(String url, String action) async {
    final response = await http.get(Uri.parse(url));
    _ensureSuccess(response, action);
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}