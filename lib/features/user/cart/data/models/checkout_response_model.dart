class CheckoutResponseModel {
  final int orderId;
  final String message;

  const CheckoutResponseModel({
    required this.orderId,
    required this.message,
  });

  factory CheckoutResponseModel.fromJson(Map<String, dynamic> json) {
    return CheckoutResponseModel(
      orderId: json["orderId"],
      message: json["message"],
    );
  }
}