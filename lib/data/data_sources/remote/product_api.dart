class ProductApi {
  Future<List<Map<String, dynamic>>> fetchProducts() async {
    return [
      {'id': '1', 'title': 'Resume Scoring'},
      {'id': '2', 'title': 'Document Preview'},
    ];
  }
}
