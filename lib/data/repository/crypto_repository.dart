import '../api/crypto_api_service.dart';
import '../models/crypto_detail_model.dart';
import '../models/crypto_market_model.dart';

/// Repository for cryptocurrency data operations
class CryptoRepository {
  final CryptoApiService _apiService;

  CryptoRepository({CryptoApiService? apiService})
      : _apiService = apiService ?? CryptoApiService();

  /// Fetches market data with pagination
  Future<List<CryptoMarketModel>> getMarkets({
    int page = 1,
    int perPage = 50,
  }) async {
    return await _apiService.getMarkets(page: page, perPage: perPage);
  }

  /// Fetches detailed coin information
  Future<CryptoDetailModel> getCoinDetail(String coinId) async {
    return await _apiService.getCoinDetail(coinId);
  }
}

