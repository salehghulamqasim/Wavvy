import 'package:wavy_app_admin/network/constant_network.dart';
import 'package:wavy_app_admin/network/mixin/fetch_booking_service.dart';
import 'package:wavy_app_admin/network/mixin/login_method.dart';
import 'package:wavy_app_admin/network/mixin/register_method.dart';
import 'package:wavy_app_admin/network/mixin/verify_account_method.dart';

class ApiNetwork extends ConstantNetwork
    with
        RegisterMethod,
        VerifyAccountMethod,
        LoginMethod,
        FetchBookingService {}
