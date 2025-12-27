import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

/// API Service class to handle all API calls to Fake Store API
class ApiService {
  // Base URL for Fake Store API
  static const String baseUrl = 'https://fakestoreapi.com';

  /// Fetches all products from the API
  /// Returns a list of Product objects
  /// Throws an exception if the API call fails
  static Future<List<Product>> getProducts() async {
    try {
      // Make GET request to the products endpoint
      final response = await http.get(
        Uri.parse('$baseUrl/products'),
      );

      // Check if the request was successful (status code 200)
      if (response.statusCode == 200) {
        // Parse the JSON response
        final List<dynamic> jsonData = json.decode(response.body) as List<dynamic>;
        
        // Convert each JSON object to a Product object
        return jsonData.map((json) => Product.fromJson(json as Map<String, dynamic>)).toList();
      } else {
        // If the request failed, throw an exception
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      // Handle any errors that occur during the API call
      throw Exception('Error fetching products: $e');
    }
  }

  /// Fetches a single product by ID
  /// Returns a Product object
  /// Throws an exception if the API call fails
  static Future<Product> getProductById(int id) async {
    try {
      // Make GET request to fetch a specific product
      final response = await http.get(
        Uri.parse('$baseUrl/products/$id'),
      );

      // Check if the request was successful
      if (response.statusCode == 200) {
        // Parse and return the product
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        return Product.fromJson(jsonData);
      } else {
        throw Exception('Failed to load product: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching product: $e');
    }
  }
}

