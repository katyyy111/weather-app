import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WeatherSearchPage extends StatefulWidget {
  const WeatherSearchPage({super.key});

  @override
  State<WeatherSearchPage> createState() => _WeatherSearchPageState();
}

class _WeatherSearchPageState extends State<WeatherSearchPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(0.3, 1.0),
            end: Alignment(-0.3, -1.0),
            colors: [Color(0xFF47BFDF), Color(0xFF4A91FF)],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 30),
            Row(
              children: [
                Icon(Icons.location_pin, color: Colors.white, size: 40),
              ],
            ),
            SizedBox(height: 50),
            SvgPicture.asset(
              'assets/icons/weather.svg',
              width: 250,
              height: 250,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white, // Background color is required
                  borderRadius: BorderRadius.circular(
                    10,
                  ), // Optional: Match your TextField border
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withAlpha(50), // Shadow color
                      spreadRadius: 5, // How much the shadow spreads
                      blurRadius: 7, // How blurry the shadow is
                      offset: Offset(0, 3), // Changes position of shadow (x, y)
                    ),
                  ],
                ),
                child: TextField(
                  onSubmitted: (value) => submitCityName(context, value),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    suffixIcon: Icon(Icons.send_rounded),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.all(15),
                    hintText: "Search city",
                    hintStyle: TextStyle(
                      color: Color(0xff444E72),
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void submitCityName(BuildContext context, String cityName) {
    // TODO: Get weather for the city
  }
}
