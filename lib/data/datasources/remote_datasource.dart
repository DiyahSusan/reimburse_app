class RemoteDatasource{
  Future<bool> loginMock(String username, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    if (username == "admin" && password == "admin") {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> reimburseMock(Map<String, dynamic> reimburseData) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
}