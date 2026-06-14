
// import 'package:flutter/widgets.dart';
// import '../apiServices/TeacherApi.dart';

// class TeacherApiProvider with ChangeNotifier {
//     bool _isLoading = false;
//     var _responseData;

//     bool get isLoading => _isLoading;
//     get responseData => _responseData;

//     TeacherApi _apiService = TeacherApi();

//     Future<void> checkOutTest(BuildContext context, Map<String, String> param) async {
//         _isLoading = true;
//         notifyListeners();
        
//         _responseData = await _apiService.checkOutTest(context, param);
        
//         _isLoading = false;
//         notifyListeners();
    
//     Future<void> checkOutAnother(BuildContext context) async {
//         _isLoading = true;
//         notifyListeners();
        
//         _responseData = await _apiService.checkOutAnother(context);
        
//         _isLoading = false;
//         notifyListeners();
//     }
//     }
// }
