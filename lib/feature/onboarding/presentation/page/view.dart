import 'package:flutter/material.dart';
import 'package:flutter_yoomi_rent/feature/onboarding/presentation/widget/build_image_container.dart';
import 'package:flutter_yoomi_rent/feature/onboarding/presentation/widget/mobile_money_container.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    // _pageController.addListener(() {});
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Row(
          children: [
            SizedBox(width: 20),
            Text("R", style: TextStyle(fontSize: 40, color: Colors.blue)),
          ],
        ),
      ),
      body: Container(
        padding: EdgeInsets.only(bottom: 180),
        child: PageView(
          controller: _pageController,
          children: [
            buildImageContainer(
              "Payez votre loyer en toute simplicité",
              "Gérez vos paiements directement depuis votre téléphone, sans vous déplacer",
              mobileMoneyContainer(),
            ),
            buildImageContainer(
              "Suivez vos loyers en temps réel",
              "Recevez vos paiements instantanément et gardez un œil sur vos revenus chaque mois",
              Image.asset(
                "assets/gif/speed.gif",
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
            buildImageContainer(
              "Quittances & rappels automatiques",
              "Recevez vos quittances en PDF ou WhatsApp et ne ratez jamais une échéance.",
              Image.asset(
                "assets/gif/receipt.gif",
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        height: 180,
        color: Colors.white,
        padding: EdgeInsets.all(30),
        child: Column(
          children: [
            Center(
              child: SmoothPageIndicator(
                controller: _pageController,
                count: 3,
                effect: WormEffect(
                  dotHeight: 10,
                  dotWidth: 10,

                  activeDotColor: Colors.blue,
                ),
                onDotClicked: (index) {
                  _pageController.animateToPage(
                    index,
                    duration: Duration(milliseconds: 500),
                    curve: Curves.ease,
                  );
                },
              ),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.grey,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    _pageController.previousPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.ease,
                    );
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.arrow_back_ios_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      Text(
                        'Retour',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ],
                  ),
                ),

                Spacer(),

                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    _pageController.nextPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.ease,
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        'Suivant',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
