import 'package:flutter/material.dart';
import 'package:sweet_shop/models/product_model.dart';
import 'package:uuid/uuid.dart';

class ProductsProvider with ChangeNotifier {
  List<ProductModel> get getProducts {
    return products;
  }

  ProductModel? findByProductId(String productId) {
    if (products.where((element) => element.productId == productId).isEmpty) {
      return null;
    }
    return products.firstWhere((element) => element.productId == productId);
  }

  List<ProductModel> findByCategory({required String categoryName}) {
    return products
        .where((element) => element.productCategory
            .toLowerCase()
            .contains(categoryName.toLowerCase()))
        .toList();
  }

  List<ProductModel> searchQuery({
    required String searchText,
    required List<ProductModel> passedList,
  }) {
    return passedList
        .where((element) => element.productTitle
            .toLowerCase()
            .contains(searchText.toLowerCase()))
        .toList();
  }

  List<String> get categories {
    return products.map((e) => e.productCategory).toSet().toList();
  }

  final List<ProductModel> products = [
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Reforma torta",
      productPrice: 680,
      productCategory: "Torte",
      productDescription:
          "Reforma torta predstavlja bogat spoj oraha i čokolade u savršeno usklađenim slojevima. Krem je pun i gladak, sa blagom notom putera koja daje posebnu dubinu ukusa.",
      productImage: "https://slatkireceptar.com/wp-content/uploads/2026/09/Reforma-torta-recept.jpg",
      productRating: 5,
      productCountInStock: 10,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Čizkejk",
      productPrice: 650,
      productCategory: "Torte",
      productDescription:
          "Čizkejk odiše svojom nežnom i kremastom teksturom koja se lagano topi u ustima. Podloga od keksa daje blagu hrskavost, dok krem donosi savršenu ravnotežu.",
      productImage: "https://www.cookwithnabeela.com/wp-content/uploads/2024/02/BlueberryCheesecake.webp",
      productRating: 4.8,
      productCountInStock: 9,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Plazma torta",
      productPrice: 630,
      productCategory: "Torte",
      productDescription:
          "Plazma torta donosi poznati ukus detinjstva u malo sofisticiranijem obliku. Mekana struktura i blagi krem stvaraju prijatan i harmoničan spoj.",
      productImage: "https://i.ytimg.com/vi/AIq5w4J_LA4/maxresdefault.jpg",
      productRating: 4.7,
      productCountInStock: 12,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Krempita",
      productPrice: 550,
      productCategory: "Kolači",
      productDescription:
          "Krempita se izdvaja svojom laganom i penastom teksturom. Svilenkasti vanila krem nežno je uklopljen između slojeva lisnatog testa.",
      productImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_BNcahfVNs5RCCI6iduTj5Sd__vy0fOMB8w&s",
      productRating: 4.9,
      productCountInStock: 7,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Matilda torta",
      productPrice: 800,
      productCategory: "Torte",
      productDescription:
          "Matilda torta je pravi izbor za ljubitelje intenzivnog čokoladnog ukusa. Bogati slojevi čokoladnog fila stvaraju pun i raskošan doživljaj.",
      productImage: "https://www.healthytastelife.com/wp-content/uploads/2025/12/Matilda-Chocolate-Cake-2.png",
      productRating: 5,
      productCountInStock: 6,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Pistać malina torta",
      productPrice: 700,
      productCategory: "Torte",
      productDescription:
          "Ova torta donosi savršenu igru nežnih i osvežavajućih ukusa. Pistać daje blagu, orašastu notu, dok malina unosi laganu svežinu.",
      productImage: "https://hmc.rs/wp-content/uploads/2024/11/PISTAC-MALINA-4.png",
      productRating: 4.9,
      productCountInStock: 5,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Dubai torta",
      productPrice: 800,
      productCategory: "Torte",
      productDescription:
          "Dubai torta inspirisana je bogatim, orijentalnim ukusima. Slojevi pistaća, čokolade i karamele daju joj pun i raskošan karakter.",
      productImage: "https://i.ytimg.com/vi/qXz_Y8Hws88/hq720.jpg",
      productRating: 5,
      productCountInStock: 4,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Kinder Bueno torta",
      productPrice: 650,
      productCategory: "Torte",
      productDescription:
          "Ova torta donosi prepoznatljiv ukus lešnika i čokolade u kremastoj formi. Lagana je, ali dovoljno bogata da zadovolji želju za slatkim.",
      productImage: "https://www.mysticcakes.com/wp-content/uploads/2018/01/sam_4709res.jpg",
      productRating: 4.8,
      productCountInStock: 7,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Čokoladna krofna",
      productPrice: 250,
      productCategory: "Krofne",
      productDescription:
          "Čokoladna krofna je mekana, topla i bogata ukusom kakaa. Preliv od čokolade dodatno naglašava njen karakter.",
      productImage: "https://thumbs.dreamstime.com/b/big-tasty-appetizing-donuts-isolated-close-up-white-background-64573559.jpg",
      productRating: 4.6,
      productCountInStock: 15,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Krofna sa jagodom",
      productPrice: 250,
      productCategory: "Krofne",
      productDescription:
          "Ova krofna donosi lagani voćni akcenat u klasičnu formu. Fil od jagode daje joj svežinu i blag, prirodan ukus.",
      productImage: "https://static.vecteezy.com/system/resources/previews/054/001/409/non_2x/three-pink-strawberry-donuts-stacked-high-png.png",
      productRating: 4.7,
      productCountInStock: 13,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Mak kolač",
      productPrice: 680,
      productCategory: "Kolači",
      productDescription:
          "Mak kolač ima prepoznatljiv i pomalo sofisticiran ukus. Njegova aroma je blago jača, ali prijatna i uravnotežena.",
      productImage: "https://www.slatkadomacica.com/wp-content/uploads/2023/05/plazma-mak-tortica-06.jpg",
      productRating: 4.5,
      productCountInStock: 8,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Torta sa jagodama",
      productPrice: 650,
      productCategory: "Torte",
      productDescription:
          "Ova torta odiše svežinom i lakoćom. Jagode daju prirodnu slatkoću, dok krem upotpunjuje teksturu.",
      productImage: "https://static.vecteezy.com/system/resources/previews/059/954/611/non_2x/a-slice-of-cake-with-strawberries-on-top-png.png",
      productRating: 4.8,
      productCountInStock: 6,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Švarcvald torta",
      productPrice: 680,
      productCategory: "Torte",
      productDescription:
          "Švarcvald torta kombinuje čokoladu, višnje i krem u savršenom balansu. Ukus je bogat, ali lepo osvežavajući.",
      productImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQIKjjedKoQBSEyp6s0xJVZMHbn4h3HoxAI4w&s",
      productRating: 5,
      productCountInStock: 5,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Američki cookie",
      productPrice: 250,
      productCategory: "Kolači",
      productDescription:
          "Američki keksići su spolja blago hrskavi, a iznutra mekani. Komadi čokolade daju dodatnu punoću ukusa.",
      productImage: "https://purepng.com/public/uploads/large/purepng.com-american-cookies-stackedcookieamericandelicioussnacksweetyummybiscuit-21525886847dc6gw.png",
      productRating: 4.6,
      productCountInStock: 12,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Pita sa višnjama",
      productPrice: 650,
      productCategory: "Pite",
      productDescription:
          "Pita sa višnjama donosi savršenu kombinaciju blago kiselkastog voća i mekog, domaćeg testa. Punjenje je sočno i aromatično.",
      productImage: "https://static.vecteezy.com/system/resources/previews/044/809/178/non_2x/a-slice-of-cherry-pie-on-a-transparent-background-png.png",
      productRating: 4.7,
      productCountInStock: 8,
    ),
    ProductModel(
      productId: const Uuid().v4(),
      productTitle: "Pita sa jabukama",
      productPrice: 650,
      productCategory: "Pite",
      productDescription:
          "Pita sa jabukama je klasičan kolač sa toplim i prijatnim ukusom. Sočne jabuke sa blagim notama cimeta savršeno se uklapaju u mekano testo.",
      productImage: "https://t3.ftcdn.net/jpg/08/01/38/90/360_F_801389000_nzLguXeraEwp8WbFGEfmFA6lVagnehPW.jpg",
      productRating: 4.8,
      productCountInStock: 10,
    ),
  ];
}