class ApiConstants {
  // Base URL
  static const String baseUrl = "https://marvsoftwares.in/akf/api";
  static const String ImageBaseUrl = "https://uxbill.com/storage/";

  // Endpoints
  static const String loginUrl = "$baseUrl/users/login";
  static const String signupUrl = "$baseUrl/signup";
  static const String logoutUrl = "$baseUrl/users/logout";
  static const String cityUrl = "$baseUrl/getCity";
  static const String blockUrl = "$baseUrl/getBlock";
  static const String panchayatUrl = "$baseUrl/getPanchayat";
  static const String gramUrl = "$baseUrl/getGram";
  static const String invoiceUrl = "$baseUrl/invoice/getall";
  static const String invoicepaidUrl = "$baseUrl/invoice/pay";
  static const String getbeneficiaryUrl = "$baseUrl/getbeneficiary";
  static const String addbeneficiaryUrl = "$baseUrl/adduserdata";
  static const String dashboardUrl = "$baseUrl/dashboard/totalsummaryjjm";
  static const String dashboardDataUrl = "$baseUrl/dashboard/totalsummaryjjm";
  // static String updateCategoryUrl(String categoryId) => "$baseUrl/user/category/$categoryId";

  // static String updateCategoryUrl(String categoryId) => "$baseUrl/user/category/$categoryId";
}
