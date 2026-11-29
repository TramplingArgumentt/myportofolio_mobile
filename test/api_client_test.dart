import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class _TagResponseClient extends http.BaseClient {
  Uri? requestedUri;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    requestedUri = request.url;
    return http.StreamedResponse(
      Stream.value(
        utf8.encode(
          '[{"id":"a7ac9a65-e3bb-4874-8e98-151b4e3106ad","name":"Flutter"}]',
        ),
      ),
      200,
      headers: {'content-type': 'application/json'},
    );
  }
}

class _TokenResponseClient extends http.BaseClient {
  String? requestBody;
  String? contentType;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final streamedRequest = request as http.Request;
    requestBody = streamedRequest.body;
    contentType = request.headers['content-type'];
    return http.StreamedResponse(
      Stream.value(utf8.encode('{"token":"test-token"}')),
      200,
      headers: {'content-type': 'application/json'},
    );
  }
}

class _ExperienceResponseClient extends http.BaseClient {
  String? method;
  String? requestBody;
  Map<String, String>? requestHeaders;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    method = request.method;
    requestHeaders = request.headers;
    if (request is http.Request) requestBody = request.body;

    final response = request.method == 'GET'
        ? '[{"id":"experience-id","title":"Developer",'
              '"description":"Built software.","category":"full-time",'
              '"get_category_display":"Full-Time","thumbnail":null,'
              '"started_at":null,"ended_at":null,"is_ongoing":true,'
              '"star_count":0,"is_starred":false,"starred_by_names":""}]'
        : '{"id":"experience-id","title":"Developer",'
              '"description":"Built software.","category":"full-time",'
              '"get_category_display":"Full-Time","thumbnail":null,'
              '"started_at":null,"ended_at":null,"is_ongoing":true,'
              '"star_count":0,"is_starred":false,"starred_by_names":""}';
    return http.StreamedResponse(
      Stream.value(utf8.encode(response)),
      request.method == 'GET' ? 200 : 201,
      headers: {'content-type': 'application/json'},
    );
  }
}

void main() {
  test('getProjectTags fetches and parses database tag options', () async {
    final client = _TagResponseClient();
    final apiClient = ApiClient(
      client: client,
      baseUrl: 'https://example.test',
    );

    final tags = await apiClient.getProjectTags();

    expect(client.requestedUri, Uri.parse('https://example.test/api/v1/tags/'));
    expect(tags, hasLength(1));
    expect(tags.single.id, 'a7ac9a65-e3bb-4874-8e98-151b4e3106ad');
    expect(tags.single.name, 'Flutter');
  });

  test('obtainToken sends credentials as JSON', () async {
    final client = _TokenResponseClient();
    final apiClient = ApiClient(
      client: client,
      baseUrl: 'https://example.test',
    );

    final token = await apiClient.obtainToken('evan', 'password');

    expect(token, 'test-token');
    expect(client.contentType, 'application/json');
    expect(jsonDecode(client.requestBody!), {
      'username': 'evan',
      'password': 'password',
    });
  });

  test('getExperiences reads the public Experience endpoint', () async {
    final client = _ExperienceResponseClient();
    final apiClient = ApiClient(
      client: client,
      baseUrl: 'https://example.test',
    );

    final experiences = await apiClient.getExperiences();

    expect(client.method, 'GET');
    expect(client.requestHeaders?['accept'], 'application/json');
    expect(client.requestHeaders?.containsKey('authorization'), isFalse);
    expect(experiences.single.title, 'Developer');
    expect(experiences.single.getCategoryDisplay, 'Full-Time');
    expect(experiences.single.isOngoing, isTrue);
  });

  test(
    'createExperience posts writable fields with token authentication',
    () async {
      final client = _ExperienceResponseClient();
      final apiClient = ApiClient(
        client: client,
        baseUrl: 'https://example.test',
      );

      final created = await apiClient.createExperience(
        const Experience(
          title: 'Developer',
          description: 'Built software.',
          category: 'full-time',
        ),
        token: 'test-token',
      );

      expect(client.method, 'POST');
      expect(client.requestHeaders?['authorization'], 'Token test-token');
      final body = jsonDecode(client.requestBody!) as Map<String, dynamic>;
      expect(body['title'], 'Developer');
      expect(body['category'], 'full-time');
      expect(body.containsKey('id'), isFalse);
      expect(body.containsKey('is_ongoing'), isFalse);
      expect(created.id, 'experience-id');
    },
  );
}
