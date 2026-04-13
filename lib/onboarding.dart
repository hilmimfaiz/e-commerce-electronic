import 'package:flutter/material.dart';
import 'package:shop_hilmi/homepage.dart';
import 'package:shop_hilmi/login.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  PageController page = PageController();
  int indexPage = 0;
  List<Map<String, String>> onBoardData = [
    {
      "title": "Hilmi Ecommerce",
      "subTitle": "Welcome to Our Online Shop",
      "image":
          "https://upload.jaknot.com/2022/09/images/products/29da62/original/health-herald-alat-terapi-akupuntur-elektronik-pijat-ems-4-pad-sy-d3.jpg",
    },
    {
      "title": "Discover Various Products",
      "subTitle": "Explore a wide range of products from trusted vendors",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-7ra0s-mb9kqlorkwagb9@resize_w450_nl.webp",
    },
    {
      "title": "Easy & Secure Shopping",
      "subTitle": "Shop your favorite items quickly and safely anytime",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-8224s-mifeoaix8lj4ff@resize_w450_nl.webp"
    },
    {
      "title": "Best Deals for You",
      "subTitle": "Enjoy exclusive discounts and special offers every day",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-7rask-m5wp88fnlokdef.webp"
    },
    {
      "title": "Fast Delivery Service",
      "subTitle": "Get your orders delivered right to your doorstep",
      "image":
          "https://down-id.img.susercontent.com/file/id-11134207-8224t-mg67s00t5bt96d.webp"
    },
  ];

  @override
  void initState() {
    super.initState();
    page = PageController();
    page.addListener(() {
      setState(() {
        indexPage = page.page?.round() ?? 0;
      });
    });
  }

  @override
  void dispose() {
    page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          Expanded(
            child: PageView.builder(
                controller: page,
                itemCount: onBoardData.length,
                itemBuilder: (context, index) {
                  return onBoardingLayout(
                      title: "${onBoardData[index]["title"]}",
                      subTitle: "${onBoardData[index]["subTitle"]}",
                      image: "${onBoardData[index]["image"]}");
                }),
          ),
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: <Widget>[
                indexPage == onBoardData.length - 1
                    ? TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                  builder: (context) => const LoginPage()));
                        },
                        child: Text(
                          "Get Started",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : const Text(""),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onBoardData.length,
                      (index) => Container(
                        margin: EdgeInsets.symmetric(horizontal: 5),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: indexPage == index
                                ? Colors.black54
                                : Colors.blueAccent),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    if (indexPage == onBoardData.length - 1) {
                      Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) => const LoginPage()));
                    } else {
                      page.nextPage(
                          duration: Duration(microseconds: 300),
                          curve: Curves.easeIn);
                    }
                  },
                  icon: Icon(Icons.arrow_forward_ios),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class onBoardingLayout extends StatelessWidget {
  const onBoardingLayout(
      {required this.title, required this.subTitle, required this.image});
  final String title;
  final String subTitle;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.network(
          image,
          height: 350,
          width: 300,
          fit: BoxFit.fill,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 350,
              width: 300,
              color: Colors.grey[300],
              child: const Icon(Icons.image_not_supported,
                  size: 50, color: Colors.grey),
            );
          },
        ),
        SizedBox(
          height: 20,
        ),
        Text(
          title,
          style: TextStyle(
              fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            subTitle,
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
        ),
      ],
    );
  }
}
