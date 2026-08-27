import '../models/demand_prediction_model.dart';
import 'demo_data_service.dart';

class DemandService {
  static Future<DemandPredictionModel> getForecast() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return DemoDataService.demandForecast;
  }
}
