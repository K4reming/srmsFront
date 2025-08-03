/// Application routes
class AppRoutes {
  // Authentication routes
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';

  // Main routes
  static const String dashboard = '/dashboard';
  static const String profile = '/profile';
  static const String settings = '/settings';

  // Menu routes
  static const String menu = '/menu';
  static const String menuDetails = '/menu/details';
  static const String addMenuItem = '/menu/add';
  static const String editMenuItem = '/menu/edit';

  // Course routes
  static const String courses = '/courses';
  static const String courseDetails = '/courses/details';
  static const String addCourse = '/courses/add';
  static const String editCourse = '/courses/edit';

  // Grade routes
  static const String grades = '/grades';
  static const String gradeDetails = '/grades/details';
  static const String addGrade = '/grades/add';
  static const String editGrade = '/grades/edit';

  // Student routes
  static const String students = '/students';
  static const String studentDetails = '/students/details';
  static const String addStudent = '/students/add';
  static const String editStudent = '/students/edit';

  // Error routes
  static const String notFound = '/404';
  static const String error = '/error';
}
