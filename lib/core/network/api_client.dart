class ApiClient {
  Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> body) async {
    return {'endpoint': endpoint, 'payload': body, 'status': 'mocked'};
  }
}
