class ProductModel {
  final String productId;
  final String productTitle;
  final double productPrice;
  final String productCategory;
  final String productDescription;
  final String productImage;
  final double productRating;
  final int productCountInStock;

  ProductModel({
    required this.productId,
    required this.productTitle,
    required this.productPrice,
    required this.productCategory,
    required this.productDescription,
    required this.productImage,
    required this.productRating,
    required this.productCountInStock,
  });
}