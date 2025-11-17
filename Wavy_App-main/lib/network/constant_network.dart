import 'package:dio/dio.dart';

abstract class ConstantNetwork {
  final dio = Dio();
  final String baseurl = 'http://localhost:3000';
  final String registerEndPoint = '/register.php';
  final String verifyEndPoint = '/verify.php';
  final String loginVerifyEndPoint = '/verify_login.php';
  final String loginEndPoint = '/login.php';
  final String fetchCommentsEndPoint = '/fetch_comments.php';
  final String searchCommentsEndPoint = '/search_comment.php';
  final String sortCommentsEndPoint = '/sort_comments.php?sort_by=';
  final String getSalonsEndPoint = '/get_salons.php';
  final String searchSalonsEndPoint = '/search_salon.php';
  final String fetchServiceEndPoint = '/get_services.php';
  final String bookingEndPoint = '/booking.php';

  final String bookServiceEndPoint = '?action=bookService';
  final String getSalonsByLocationEndPoint = '?action=getSalonsByLocation';
  final String getSalonsByServiceEndPoint = '?action=getSalonsByService';
  final String getSalonsByRatingEndPoint = '?action=getSalonsByRating';
  final String getSalonReviewsEndPoint = '?action=getSalonReviews';
  final String addReviewEndPoint = '?action=addReview';
  final String getSalonBookingsEndPoint = '?action=getSalonBookings';
  final String addServiceEndPoint = '?action=addService';
  final String updateServiceEndPoint = '?action=updateService';
}
