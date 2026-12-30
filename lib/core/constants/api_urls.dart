import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiUrls {
  static final String _host = dotenv.env['BASE_HOST']!;

  static final String baseURL = '$_host/api/';
  static final String registerToken = '${baseURL}DeviceToken/register';
  static final String register = '${baseURL}Auth/register';
  static final String userProfile = '${baseURL}users/profile';
  static final String login = '${baseURL}Auth/login';
  static final String googleLogin = '${baseURL}Auth/google';
  static final String sendCode = '${baseURL}Auth/SendCode';
  static final String verifyCode = '${baseURL}Auth/RestPassword';
  static final String propertyType = '${baseURL}PropertyTypes';
  static final String property = '${baseURL}Properties';
  static final String favorites = '${baseURL}Favorites';
  static final String locations = '${baseURL}Locations';
  static String favoritesByUserId(String userId) => '$favorites/$userId';
  static final String user = '${baseURL}UserManagements/Users';
  static String userByUserId(String userId) => '$user/$userId';
  static String favoriteToggle(int id, String userId) =>
      '${baseURL}Favorites/$id/toggle?customerId=$userId';
  static String propertyDetails(int id) => '${baseURL}Properties/$id';
  static final String notifications = '${baseURL}Notifications';
  static final String notificationHub = '$_host/hubs/notifications';
    static final String appointment = '${baseURL}Appointments';
  static String appointmentById(int id) => '$appointment/$id';
  static String appointmentStatus(int id) => '$appointment/$id/status';
  static final String editUser = '${baseURL}UserManagements/edit-user';
  static String editUserByUserId(String userId) => '$editUser/$userId';

  static final String sendMessage = '${baseURL}Messages';
  static final String conversations = '${baseURL}Messages/conversations';
  static String conversationMessages(int conversationId) =>
      '${baseURL}Messages/conversations/$conversationId';
  static String markAsRead(int conversationId) =>
      '${baseURL}Messages/conversations/$conversationId/read';
}