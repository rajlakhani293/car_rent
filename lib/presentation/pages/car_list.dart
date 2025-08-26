import 'package:car_rent/data/models/car.dart';
import 'package:car_rent/presentation/widgets/car_card.dart';
import 'package:flutter/material.dart';

import 'car_details.dart';

class CarList extends StatelessWidget {
  final List<Car> cars = [
    Car(
      img: "assets/images/bmw.jpeg",
      model: "Bmw M4",
      distance: 870,
      fuelCapacity: 50,
      pricePerHour: 10000,
    ),
    Car(
      img: "assets/images/car_image.png",
      model: "Fortuner",
      distance: 500,
      fuelCapacity: 60,
      pricePerHour: 50000,
    ),
    Car(
      img: "assets/images/mercedes_amg_gt.jpg",
      model: "Mercedes Amg Gt",
      distance: 650,
      fuelCapacity: 30,
      pricePerHour: 2000,
    ),
    Car(
      img: "assets/images/merced.jpg",
      model: "Mercedes",
      distance: 1100,
      fuelCapacity: 55,
      pricePerHour: 3000,
    ),Car(
      img: "assets/images/mutang.jpg",
      model: "Mustang",
      distance: 1100,
      fuelCapacity: 55,
      pricePerHour: 3000,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Choose Your Car"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          return GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => CarDetails(car: cars[index])));

              },
              child: CarCard(car: cars[index]));
        },
      ),
    );
  }
}
