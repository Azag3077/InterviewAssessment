import 'package:country_state_city/country_state_city.dart' as csc;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../weather_details/page.dart';

final homePageProvider =
    AsyncNotifierProvider<HomePageNotifier, List<csc.State>>(
      HomePageNotifier.new,
    );

class HomePageNotifier extends AsyncNotifier<List<csc.State>> {
  @override
  Future<List<csc.State>> build() async => await csc.getStatesOfCountry('NG');

  Future<void> onStatePressed(BuildContext context, csc.State state) async {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => WeatherDetailsPage(state: state)),
    );
  }
}
