import 'package:flutter/material.dart';
import '../custom_textfield.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final distanceController = TextEditingController();
  final consumptionController = TextEditingController();
  final priceController = TextEditingController();

  String tripType = "City";
  String result = "";

  void calculate() {
    if (distanceController.text.isEmpty ||
        consumptionController.text.isEmpty ||
        priceController.text.isEmpty) {
      showError("Please fill all fields");
      return;
    }

    double distance = double.parse(distanceController.text);
    double consumption = double.parse(consumptionController.text);
    double price = double.parse(priceController.text);

    if (tripType == "City") {
      consumption *= 1.1;
    } else {
      consumption *= 0.9;
    }

    double fuel = (distance * consumption) / 100;
    double cost = fuel * price;

    setState(() {
      result =
          "Fuel Needed: ${fuel.toStringAsFixed(2)} L\nTotal Cost: ${cost.toStringAsFixed(2)}";
    });

    showResultDialog(fuel, cost);
  }

  void showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  void showResultDialog(double fuel, double cost) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Trip Result"),
        content: Text(
          "Fuel Needed: ${fuel.toStringAsFixed(2)} L\nTotal Cost: ${cost.toStringAsFixed(2)}",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          )
        ],
      ),
    );
  }

  void reset() {
    distanceController.clear();
    consumptionController.clear();
    priceController.clear();
    setState(() {
      result = "";
      tripType = "City";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Fuel Planner"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(Icons.local_gas_station, size: 80, color: Colors.blue),
            SizedBox(height: 20),

            CustomTextField(
              controller: distanceController,
              label: "Distance (km)",
            ),
            SizedBox(height: 15),

            CustomTextField(
              controller: consumptionController,
              label: "Consumption (L/100km)",
            ),
            SizedBox(height: 15),

            CustomTextField(
              controller: priceController,
              label: "Fuel Price",
            ),
            SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: tripType,
              items: ["City", "Highway"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  tripType = val!;
                });
              },
              decoration: InputDecoration(
                labelText: "Trip Type",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: calculate,
                  icon: Icon(Icons.calculate),
                  label: Text("Calculate"),
                ),
                ElevatedButton.icon(
                  onPressed: reset,
                  icon: Icon(Icons.refresh),
                  label: Text("Reset"),
                ),
              ],
            ),

            SizedBox(height: 20),

            Text(
              result,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}