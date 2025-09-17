import 'package:akf/models/responses/benifeciory_response.dart';
import 'package:akf/views/dashboard/benifeciory_screen.dart';
import 'package:akf/views/profile/add_account_screen.dart';
import 'package:akf/views/profile/help_support_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import '../views/auth/forgot_password_screen.dart';
import '../views/auth/login_screen.dart';
import '../views/auth/registration_screen.dart';
import '../views/dashboard/add_benifeciory.dart';
import '../views/dashboard/dashboard_screen.dart';
import '../views/mission_selection_screen.dart';
import '../views/splash_screen.dart';

class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const registration = '/registration';
  static const forgot = '/forgot';
  static const dashboard = '/dashboard';
  static const addbeneficiary = '/addbeneficiary';
  static const beneficiary = '/beneficiary';
  static const missionSelection = '/missionSelection';
  static const addAccount = '/addAccount';
  static const helpSupport = '/helpSupport';



  static const _defaultTransition = Transition.cupertino;
  static const _transitionDuration = Duration(milliseconds: 500);

  static GetPage _buildPage({
    required String name,
    required GetPageBuilder page,
  }) {
    return GetPage(
      name: name,
      page: page,
      transition: _defaultTransition,
      transitionDuration: _transitionDuration,
    );
  }

  static List<GetPage> getRoutes() {
    return [
      _buildPage(name: splash, page: () => const SplashScreen()),
      _buildPage(name: login, page: () => const LoginScreen()),
      _buildPage(name: registration, page: () => const RegistrationScreen()),
      _buildPage(name: forgot, page: () => const ForgotPasswordScreen()),
      _buildPage(name: dashboard, page: () => const DashboardScreen()),
      _buildPage(name: addbeneficiary, page: () => const AddBeneficiaryScreen()),
      _buildPage(name: beneficiary, page: () =>  BeneficiaryScreen()),
      _buildPage(name: missionSelection, page: () =>  MissionSelectionScreen()),
      _buildPage(name: addAccount, page: () =>  AddAccountScreen()),
      _buildPage(name: helpSupport, page: () =>  HelpSupportScreen()),

    ];
  }
}
