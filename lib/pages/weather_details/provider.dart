import 'package:country_state_city/country_state_city.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final detailsPageProvider =
    AsyncNotifierProvider<DetailsPageNotifier, List<State>>(
      DetailsPageNotifier.new,
    );

class DetailsPageNotifier extends AsyncNotifier<List<State>> {
  @override
  Future<List<State>> build() async => await getStatesOfCountry('NG');

  Future<void> onStatePressed(State state) async {}
}

void asa(String state) {
  const baseUrl = 'https://api.weatherapi.com/v1/';
  const path = 'current.json';

  final data = {'q': state, 'key': 'a2396e2547cb476082e110537260902'};
}
