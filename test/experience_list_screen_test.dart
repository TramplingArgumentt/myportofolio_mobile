import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:provider/provider.dart';

class _ExperienceListClient extends http.BaseClient {
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    const body =
        '[{"id":"experience-id","title":"Developer",'
        '"description":"Built software.","category":"full-time",'
        '"get_category_display":"Full-Time","thumbnail":null,'
        '"started_at":null,"ended_at":null,"is_ongoing":true,'
        '"star_count":2,"is_starred":true,"starred_by_names":"evan"}]';
    return http.StreamedResponse(
      Stream.value(utf8.encode(body)),
      200,
      headers: {'content-type': 'application/json'},
    );
  }
}

void main() {
  testWidgets('Experience list opens a detail view of the selected record', (
    tester,
  ) async {
    final apiClient = ApiClient(
      client: _ExperienceListClient(),
      baseUrl: 'https://example.test',
    );

    await tester.pumpWidget(
      Provider<ApiClient>.value(
        value: apiClient,
        child: const MaterialApp(home: ExperienceListScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Developer'), findsOneWidget);
    await tester.tap(find.widgetWithText(ListTile, 'Developer'));
    await tester.pumpAndSettle();

    expect(find.text('Experience Details'), findsOneWidget);
    expect(find.text('Built software.'), findsOneWidget);
    expect(find.text('Full-Time'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('evan'), findsOneWidget);
  });
}
