import 'package:battle_net/battle_net.dart';
import 'package:test/test.dart';

import '../../integration/credentials.dart';

void main() {
  group('build authorization uri', () {
    test('build authorization uri', () {
      final Uri redirectUri = Uri.parse('https://localhost');
      final List<BattleNetScope> scope = <BattleNetScope>[
        BattleNetScope.openid,
        BattleNetScope.wowProfile,
      ];
      final Uri expected = Uri.https(
        'oauth.battle.net',
        '/authorize',
        <String, String>{
          'response_type': 'code',
          'client_id': clientId,
          'redirect_uri': redirectUri.toString(),
          'scope':
              '${BattleNetScope.openid.name} ${BattleNetScope.wowProfile.name}',
        },
      );
      final BattleNet battleNet = BattleNet(
        clientId: clientId,
        clientSecret: clientSecret,
        logLevel: LogLevel.NONE,
        enableReleaseLogging: false,
      );
      final Uri actual = battleNet.buildAuthorizationUri(
        redirectUri: redirectUri,
        scope: scope,
      );
      expect(actual, expected);
      battleNet.close();
    });

    test(
      'supports state, PKCE, and encodes special characters in redirectUri',
      () {
        final Uri redirectUri = Uri.parse(
          'https://localhost/cb?foo=1&injected=true',
        );
        final BattleNet battleNet = BattleNet(
          clientId: 'cid',
          clientSecret: 'csec',
          logLevel: LogLevel.NONE,
          enableReleaseLogging: false,
        );
        final Uri actual = battleNet.buildAuthorizationUri(
          redirectUri: redirectUri,
          scope: const <BattleNetScope>[BattleNetScope.openid],
          state: 'csrf-token-123',
          codeChallenge: 'challenge-abc',
        );
        expect(actual.queryParameters['state'], 'csrf-token-123');
        expect(actual.queryParameters['code_challenge'], 'challenge-abc');
        expect(actual.queryParameters['code_challenge_method'], 'S256');
        expect(
          actual.queryParameters['redirect_uri'],
          'https://localhost/cb?foo=1&injected=true',
        );
        expect(actual.queryParameters.containsKey('injected'), isFalse);
        battleNet.close();
      },
    );

    test(
      'supports state, PKCE, and encodes special characters in redirectUri',
      () {
        final Uri redirectUri = Uri.parse(
          'https://localhost/cb?foo=1&injected=true',
        );
        final BattleNet battleNet = BattleNet(
          clientId: 'cid',
          clientSecret: 'csec',
          logLevel: LogLevel.NONE,
          enableReleaseLogging: false,
        );
        final Uri actual = battleNet.buildAuthorizationUri(
          redirectUri: redirectUri,
          scope: const <BattleNetScope>[BattleNetScope.openid],
          state: 'csrf-token-123',
          codeChallenge: 'challenge-abc',
        );
        expect(actual.queryParameters['state'], 'csrf-token-123');
        expect(actual.queryParameters['code_challenge'], 'challenge-abc');
        expect(actual.queryParameters['code_challenge_method'], 'S256');
        expect(
          actual.queryParameters['redirect_uri'],
          'https://localhost/cb?foo=1&injected=true',
        );
        expect(actual.queryParameters.containsKey('injected'), isFalse);
        battleNet.close();
      },
    );
  });
}
