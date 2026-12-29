import 'dart:async';
import 'dart:io';

import 'package:collab_nepal/pages/brand_dashboard_page.dart';
import 'package:collab_nepal/pages/creator_dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart' show debugNetworkImageHttpClientProvider;
import 'package:flutter_test/flutter_test.dart';

void main() {
  final offlineHttpClient = _OfflineHttpClient();

  testWidgets('Brand Dashboard content, image fallbacks, and navigation', (
    tester,
  ) async {
    offlineHttpClient.requestedUris.clear();
    debugNetworkImageHttpClientProvider = () => offlineHttpClient;
    addTearDown(() => debugNetworkImageHttpClientProvider = null);

    await tester.pumpWidget(const MaterialApp(home: BrandDashboardPage()));
    await tester.pumpAndSettle();

    expect(find.text('Namaste, Himalayan Coffee House!'), findsOneWidget);
    expect(
      find.text('Find the right creator for your next campaign.'),
      findsOneWidget,
    );
    expect(find.text('2'), findsOneWidget);
    expect(find.text('Active Campaigns'), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    expect(find.text('New Applications'), findsOneWidget);
    expect(find.text('Create a Campaign'), findsOneWidget);
    expect(find.text('Latest Campaign'), findsOneWidget);
    expect(find.text('Promote Our New Coffee Collection'), findsOneWidget);
    expect(find.text('Open'), findsOneWidget);
    expect(find.text('NPR 5,000'), findsOneWidget);
    expect(find.text('Kathmandu'), findsOneWidget);
    expect(find.text('8 Applicants'), findsOneWidget);
    expect(find.text('View Campaign'), findsOneWidget);

    expect(find.byIcon(Icons.local_cafe_outlined), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ClipOval),
        matching: find.byIcon(Icons.person_outline),
      ),
      findsOneWidget,
    );
    expect(
      offlineHttpClient.requestedUris,
      containsAll([
        Uri.parse(
          'https://static.vecteezy.com/system/resources/previews/071/295/550/non_2x/your-brand-coffee-logo-design-illustration-free-vector.jpg',
        ),
        Uri.parse(
          'https://img.magnific.com/free-psd/coffee-time-social-media-post-template_505751-7871.jpg?semt=ais_hybrid&w=740&q=80',
        ),
      ]),
    );

    await _verifyNavigation(tester, 'Namaste, Himalayan Coffee House!');
  });

  testWidgets('Creator Dashboard content, image fallbacks, and navigation', (
    tester,
  ) async {
    offlineHttpClient.requestedUris.clear();
    debugNetworkImageHttpClientProvider = () => offlineHttpClient;
    addTearDown(() => debugNetworkImageHttpClientProvider = null);

    await tester.pumpWidget(const MaterialApp(home: CreatorDashboardPage()));
    await tester.pumpAndSettle();

    expect(find.text('Namaste, Aayush!'), findsOneWidget);
    expect(
      find.text('Discover opportunities and grow your influence.'),
      findsOneWidget,
    );
    expect(find.text('3'), findsOneWidget);
    expect(find.text('Active Applications'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('Ongoing Collaborations'), findsOneWidget);
    expect(find.text('Recommended Campaigns'), findsOneWidget);
    expect(find.text('Himalayan Coffee Promotion'), findsOneWidget);
    expect(find.text('Himalayan Coffee House'), findsOneWidget);
    expect(find.text('NPR 5,000'), findsOneWidget);
    expect(find.text('Kathmandu'), findsOneWidget);
    expect(find.text('Open'), findsOneWidget);
    expect(find.text('View Details'), findsOneWidget);

    expect(find.byIcon(Icons.campaign_outlined), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ClipOval),
        matching: find.byIcon(Icons.person_outline),
      ),
      findsOneWidget,
    );
    expect(
      offlineHttpClient.requestedUris,
      containsAll([
        Uri.parse(
          'https://image.tmdb.org/t/p/w500/j1eGlMetM8kFFc96ZHYaJ97BfA2.jpg',
        ),
        Uri.parse(
          'https://media.posterstore.com/site_images/68630a38603ad773cc39b235_596112102_PS53136-5.jpg',
        ),
      ]),
    );

    await _verifyNavigation(tester, 'Namaste, Aayush!');
  });
}

Future<void> _verifyNavigation(WidgetTester tester, String homeHeading) async {
  const destinations = ['Discover', 'Work', 'Messages', 'Profile'];

  for (final destination in destinations) {
    await tester.tap(find.text(destination));
    await tester.pumpAndSettle();
    expect(find.text('$destination coming soon'), findsOneWidget);
  }

  await tester.tap(find.text('Home'));
  await tester.pumpAndSettle();
  expect(find.text(homeHeading), findsOneWidget);
}

class _OfflineHttpClient implements HttpClient {
  final List<Uri> requestedUris = [];

  @override
  Future<HttpClientRequest> getUrl(Uri url) async {
    requestedUris.add(url);
    return _OfflineHttpRequest();
  }

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) => getUrl(url);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _OfflineHttpRequest implements HttpClientRequest {
  @override
  Future<HttpClientResponse> close() async {
    return _OfflineHttpResponse(HttpStatus.notFound);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _OfflineHttpResponse extends Stream<List<int>>
    implements HttpClientResponse {
  _OfflineHttpResponse(this.statusCode);

  @override
  final int statusCode;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int>)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    return const Stream<List<int>>.empty().listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
