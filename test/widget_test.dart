import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pulse_music_player/bloc/pulse_bloc.dart';
import 'package:pulse_music_player/main.dart';
import 'package:pulse_music_player/services/itunes_api_service.dart';
import 'package:pulse_music_player/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('PulseApp renders Discover, Search, and Library navigation', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final bloc = PulseBloc(
      storage: StorageService(prefs),
      api: ItunesApiService(),
    );

    await tester.pumpWidget(
      BlocProvider.value(value: bloc, child: const PulseApp()),
    );
    await tester.pump();

    expect(find.text('Pulse'), findsWidgets);
    expect(find.text('Discover'), findsWidgets);
    expect(find.text('Search'), findsWidgets);
    expect(find.text('Library'), findsWidgets);

    await tester.runAsync(() => bloc.close());
  });
}
