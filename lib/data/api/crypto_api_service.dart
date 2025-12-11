import 'package:dio/dio.dart';
import '../models/crypto_detail_model.dart';
import '../models/crypto_market_model.dart';

/// API service for fetching cryptocurrency data from CoinGecko
class CryptoApiService {
  final Dio _dio;
  static const String baseUrl = 'https://api.coingecko.com/api/v3';

  CryptoApiService({Dio? dio}) : _dio = dio ?? Dio();

  /// Fetches market data for cryptocurrencies with pagination
  /// 
  /// [page] - Page number (starts from 1)
  /// [perPage] - Number of items per page (default: 50)
  Future<List<CryptoMarketModel>> getMarkets({
    int page = 1,
    int perPage = 50,
  }) async {
    try {
      final response = await _dio.get(
        '$baseUrl/coins/markets',
        queryParameters: {
          'vs_currency': 'usd',
          'order': 'market_cap_desc',
          'per_page': perPage,
          'page': page,
          'sparkline': false,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data
            .map((json) => CryptoMarketModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to load markets: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Connection timeout. Please check your internet connection.');
      } else if (e.type == DioExceptionType.badResponse) {
        throw Exception('Server error: ${e.response?.statusCode}');
      } else {
        throw Exception('Failed to fetch data: ${e.message}');
      }
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  /// Fetches detailed information for a specific cryptocurrency
  Future<CryptoDetailModel> getCoinDetail(String coinId) async {
    try {
      final response = await _dio.get(
        '$baseUrl/coins/$coinId',
        queryParameters: {
          'localization': false,
          'tickers': false,
          'market_data': true,
          'community_data': false,
          'developer_data': false,
          'sparkline': false,
        },
      );

      if (response.statusCode == 200) {
        return CryptoDetailModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw Exception('Failed to load coin detail: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception('Connection timeout. Please check your internet connection.');
      } else if (e.type == DioExceptionType.badResponse) {
        throw Exception('Server error: ${e.response?.statusCode}');
      } else {
        throw Exception('Failed to fetch data: ${e.message}');
      }
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}

