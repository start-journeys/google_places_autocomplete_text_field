import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_places_autocomplete_text_field/google_places_autocomplete_text_field.dart';

void main() {
  testWidgets('a removed field stops listening to a controller it was given', (
    tester,
  ) async {
    final controller = TextEditingController(text: 'St Mary');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: GooglePlacesAutoCompleteTextFormField(
            textEditingController: controller,
            config: const GoogleApiConfig(apiKey: ''),
          ),
        ),
      ),
    );
    await tester.pumpWidget(const SizedBox());

    controller.clear();

    expect(tester.takeException(), isNull);
  });
}
