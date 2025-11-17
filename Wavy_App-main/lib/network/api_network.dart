import 'package:wavy_app/network/constant_network.dart';
import 'package:wavy_app/network/mixin/booking_service.dart';
import 'package:wavy_app/network/mixin/fetch_comments.dart';
import 'package:wavy_app/network/mixin/fetch_salons.dart';
import 'package:wavy_app/network/mixin/fetch_service.dart';
import 'package:wavy_app/network/mixin/login_method.dart';
import 'package:wavy_app/network/mixin/register_method.dart';
import 'package:wavy_app/network/mixin/search_comment.dart';
import 'package:wavy_app/network/mixin/search_salon.dart';
import 'package:wavy_app/network/mixin/sort_comments.dart';
import 'package:wavy_app/network/mixin/verify_account_method.dart';

class ApiNetwork extends ConstantNetwork
    with
        RegisterMethod,
        VerifyAccountMethod,
        LoginMethod,
        FetchComments,
        SearchComment, SortComments, FetchSalons, SearchSalons, FetchService, BookingService{}
