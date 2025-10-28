
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class OfferPage extends StatelessWidget{
  const OfferPage({super.key});


  @override
  Widget build(BuildContext context) {
    return CarouselSlider( options: CarouselOptions(height: 200.0),
    items: [
      Container(
        margin: EdgeInsets.all(10),

        decoration:BoxDecoration(
          borderRadius: BorderRadius.circular(16),
         image:DecorationImage(image: )
         fit: BoxFit.cover
           imageasset("assets/home02"))

        )
        )

    ]
  }
}

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(items: [
      Container(child: Image.asset('assets/Adohnedfjukhgirzefvrfeh28-scaled.jpg'),),
      Container(child: Image.asset('assets/OIP.egfrtegwebp'),),
      Container(child: Image.asset('assets/th.webp'),)

    ], 
    options: CarouselOptions(height: 200.0));
}
}