import 'package:dio/dio.dart';

abstract class ConstantNetwork {
  final dio = Dio();
  final String baseurl = 'http://localhost:3000';
  final String registerEndPoint = '/register.php';
  final String verifyEndPoint = '/verify.php';
  final String loginVerifyEndPoint = '/verify_login.php';
  final String loginEndPoint = '/login.php';
  final String getSalonBookingsEndPoint =
      '/api.php?action=getSalonBookings&salon_id=1';
}
