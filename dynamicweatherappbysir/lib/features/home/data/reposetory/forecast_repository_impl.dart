import 'package:dartz/dartz.dart';
import 'package:dynamicweatherappbysir/core/error/app_exceptions.dart';
import '';

import '../../../../core/error/app_failures.dart';
import '../../domain/entities/weather_forcast_entity.dart';
import '../../domain/reposetory/forcast_reposetory.dart';
import '../../domain/reposetory/weather_reposetory.dart';
import '../datasource/weather_remot_data_source.dart';
import '../models/forcastmodels.dart' hide CurrentForecastEntity;
import '../datasource/forcast_remote_data_source.dart';
/*यह कौन है? (WeatherRepositoryImpl)
यह WeatherRepository नाम के एक "कॉन्ट्रैक्ट" को पूरा करता है। इसका मतलब है कि इसने वादा किया है कि यह मौसम लाने का काम करेगा।
यह काम कैसे करता है?
यह खुद इंटरनेट से डेटा नहीं लाता। यह अपने एक हेल्पर (WeatherRemoteDataSource) को यह काम करने के लिए कहता है।
यह हेल्पर इंटरनेट पर जाकर असली डेटा लेकर आता है।
सबसे ज़रूरी बात: सफल या असफल? (Either<Failure, WeatherEntity>)
जब यह डेटा लाने की कोशिश करता है, तो दो ही बातें हो सकती हैं:
सफलता (Success): अगर डेटा सही-सलामत मिल गया, तो यह उस डेटा को एक Right बॉक्स में डालकर लौटा देता है। Right का मतलब है "सब ठीक है"।
असफलता (Failure): अगर कोई गड़बड़ हो गई (जैसे इंटरनेट नहीं चल रहा या सर्वर ने कोई एरर दिया), तो यह उस गड़बड़ की जानकारी को एक Left बॉक्स में डालकर लौटा देता है। Left का मतलब है "कुछ गलत हुआ"।*/

class ForecastReposetoryImpl implements ForecastReposetory {
  final ForecastRemoteDataSource forecastRemoteDataSource;

  ForecastReposetoryImpl({required this.forecastRemoteDataSource});

  Future<Either<Failure, List<CurrentForecastEntity>>> getWeatherForecast(
    String lat,
    String lon,
    String appId,
  ) async {
    try {
      final editUser = await forecastRemoteDataSource.getWeatherForecast(
        lat,
        lon,
        appId,
      );
      return Right(editUser.cast<CurrentForecastEntity>());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(
        ServerFailure(message: 'Unexpected error occurred', statusCode: 500),
      );
    }
  }
}
