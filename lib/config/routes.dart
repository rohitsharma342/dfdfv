import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/menu_item_detail_screen.dart';
import '../screens/reservation_screen.dart';
import '../screens/orders_screen.dart';
import '../screens/profile_screen.dart';
import '../models/menu_item.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String dashboard = '/dashboard';
  static const String menuItemDetail = '/menu-item-detail';
  static const String reservation = '/reservation';
  static const String orders = '/orders';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildPageRoute(const SplashScreen(), settings);
      case login:
        return _buildPageRoute(const LoginScreen(), settings);
      case signup:
        return _buildPageRoute(const SignupScreen(), settings);
      case dashboard:
        return _buildPageRoute(const DashboardScreen(), settings);
      case menuItemDetail:
        final menuItem = settings.arguments as MenuItem;
        return _buildPageRoute(MenuItemDetailScreen(menuItem: menuItem), settings);
      case reservation:
        return _buildPageRoute(const ReservationScreen(), settings);
      case orders:
        return _buildPageRoute(const OrdersScreen(), settings);
      case profile:
        return _buildPageRoute(const ProfileScreen(), settings);
      default:
        return _buildPageRoute(const SplashScreen(), settings);
    }
  }

  static PageRouteBuilder _buildPageRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);
        return SlideTransition(position: offsetAnimation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}