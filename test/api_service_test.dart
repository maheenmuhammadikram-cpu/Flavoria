
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:flavoria/services/api_service.dart';

void main() {
  group('ApiService Tests', () {
    test('200 - Successfully fetches posts', () async {
      final client = MockClient((request) async {
        return http.Response(
          jsonEncode([
            {
              'userId': 1,
              'id': 1,
              'title': 'Test Post',
              'body': 'This is a test post.',
            }
          ]),
          200,
        );
      });

      final service = ApiService(client: client);
      final posts = await service.fetchPosts();

      expect(posts.length, 1);
      expect(posts.first['title'], 'Test Post');

      client.close();
    });

    test('404 - Handles Not Found error', () async {
      final client = MockClient((request) async {
        return http.Response('Not Found', 404);
      });

      final service = ApiService(client: client);

      expect(
        () => service.fetchPosts(),
        throwsA(
          predicate(
            (error) => error.toString().contains('404'),
          ),
        ),
      );

      client.close();
    });

    test('500 - Handles Server Error', () async {
      final client = MockClient((request) async {
        return http.Response('Server Error', 500);
      });

      final service = ApiService(client: client);

      expect(
        () => service.fetchPosts(),
        throwsA(
          predicate(
            (error) => error.toString().contains('500'),
          ),
        ),
      );

      client.close();
    });

    test('Invalid JSON - Handles format error', () async {
      final client = MockClient((request) async {
        return http.Response('Invalid JSON', 200);
      });

      final service = ApiService(client: client);

      expect(
        () => service.fetchPosts(),
        throwsA(
          predicate(
            (error) => error.toString().contains('Invalid data'),
          ),
        ),
      );

      client.close();
    });
  });
}
