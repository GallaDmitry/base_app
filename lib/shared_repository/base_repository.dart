import 'package:dio/dio.dart';


/// A repository class for handling API requests using [Dio].
class BaseApiRepository {
  final Dio api;

  /// Constructs a [BaseApiRepository] with the given [Dio] instance.
  BaseApiRepository(this.api);

  /// Extracts a new ID from the given [response].
  ///
  /// If the response contains the specified [idName], it returns the corresponding ID value.
  /// Otherwise, it returns an empty string.
  ///
  /// - Parameters:
  ///   - response: The response object from which to extract the ID.
  ///   - idJson: The JSON key containing the ID data.
  ///   - idName: The name of the ID field to extract.
  /// - Returns: The extracted ID as a [String].
  String newId(Response? response, String idJson, String idName) {
    if (response != null && response.data.toString().contains(idName)) {
      final data = response.data[idJson];
      return data[idName].toString();
    } else {
      return '';
    }
  }

  /// Checks if the given [response] indicates a successful operation.
  ///
  /// If the response contains a 'success' field, it returns its value.
  /// Otherwise, it returns false.
  ///
  /// - Parameters:
  ///   - response: The response object to check for success.
  /// - Returns: A boolean indicating whether the operation was successful.
  bool isSuccessful(Response? response) {
    if (response != null && response.data.toString().contains("success")) {
      return response.data['success'];
    } else {
      return false;
    }
  }
}
