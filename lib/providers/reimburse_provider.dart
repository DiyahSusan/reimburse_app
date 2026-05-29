import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../data/models/reimburse_model.dart';
import '../data/datasources/remote_datasource.dart';

class ReimburseProvider extends ChangeNotifier{
  final RemoteDatasource _remoteDatasource = RemoteDatasource();
  final _reimburseBox = Hive.box('reimburseBox');
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List get allDataReimburse {
    return _reimburseBox.values.toList().reversed.toList();
  }

  Future<void> saveReimburse({
    required String date,
    required String place,
    required int totalCost,
    required BuildContext context,
  }) async{
    _isLoading = true;
    notifyListeners();

    final newData = ReimburseModel(
      date: date,
      place: place,
      totalCost: totalCost,
    );

    var connectivityResult = await (Connectivity().checkConnectivity());
    bool isOnline = !connectivityResult.toString().contains('none');

    Map<String, dynamic> dataMap = Map<String, dynamic>.from(newData.toMap());

    if (isOnline){
      bool success = await _remoteDatasource.reimburseMock(newData.toMap());

      dataMap['isSynced'] = success;
      await _reimburseBox.add(dataMap);

      if (context.mounted){
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Data successfully saved.")),
        );
      }
    }
    else{
      dataMap['isSynced'] = false;
      await _reimburseBox.add(dataMap);

      if (context.mounted){
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Offline. Data is stored locally.")),
        );
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> syncPendingData() async{
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult.contains(ConnectivityResult.none)) return;

    if(_reimburseBox.isNotEmpty){
      for (int i=0; i < _reimburseBox.length; i++) {
        var localData = Map<String, dynamic>.from(_reimburseBox.getAt(i));

        if (localData['isSynced'] == false || localData['isSynced'] == null){
          bool success = await _remoteDatasource.reimburseMock(localData);
          if (success) {
            localData['isSynced'] = true;
            await _reimburseBox.putAt(i, localData);
          }
        }
      }
      notifyListeners();
    }
  }
}