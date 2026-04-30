class APIConstants {
  APIConstants._();

  static const String baseURL =
      "https://ecomapi.projectnest.co.in/ecommerce-api";

  static const String signUpEndPoint = "$baseURL/user/registration";
  static const String loginEndPoint = "$baseURL/user/login";
  static const String categoriesEndPoint = "$baseURL/categories";
  static const String productsEndPoint = "$baseURL/products";
  static const String addToCartEndPoint = "$baseURL/add-to-cart";
  static const String viewCartEndPoint = "$baseURL/product/view-cart";
  static const String decrementCartQtyEndPoint = "$baseURL/product/decrement-quantity";
  static const String deleteCartEndPoint = "$baseURL/product/delete-cart";
  static const String getOrderEndPoint = "$baseURL/product/get-bloc";
  static const String createOrderEndPoint = "$baseURL/product/create-bloc";

}
