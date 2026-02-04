import 'package:cart_demo/utils/app_images.dart';
import '../models/product.dart';

List<Product> getInitialProducts() {
  return const [
    Product(
      id: '1',
      name: 'Smartphone Pro',
      price: 9999.00,
      imageUrl: AppImages.smartphonePro,
    ),
    Product(
      id: '2',
      name: 'Laptop Ultra',
      price: 29999.00,
      imageUrl: AppImages.laptopUltra,
    ),
    Product(
      id: '3',
      name: 'Wireless Headphones',
      price: 1999.99,
      imageUrl: AppImages.wirelessHeadphone,
    ),
    Product(
      id: '4',
      name: 'Smart Watch 5',
      price: 2999.50,
      imageUrl: AppImages.smartWatch,
    ),
    Product(
      id: '5',
      name: '4K Camera',
      price: 7799.00,
      imageUrl: AppImages.camera,
    ),
    Product(
      id: '6',
      name: 'Gaming Console',
      price: 4999.99,
      imageUrl: AppImages.gamingConsole,
    ),
    Product(
      id: '7',
      name: 'Smartphone',
      price: 7999.00,
      imageUrl: AppImages.smartphone,
    ),
    Product(
      id: '8',
      name: 'Laptop',
      price: 20999.00,
      imageUrl: AppImages.laptop,
    ),
    Product(
      id: '9',
      name: 'Headphones',
      price: 999.99,
      imageUrl: AppImages.headphone,
    ),
  ];
}
