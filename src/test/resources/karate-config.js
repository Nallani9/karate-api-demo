function fn() {
  var url = karate.properties['demoUrl'] || 'http://127.0.0.1:8080';
  karate.configure('connectTimeout', 5000);
  karate.configure('readTimeout', 5000);
  var auth = karate.callSingle('classpath:features/oauth.feature', {
    oauthBaseUrl: url,
    clientId: 'demo-client',
    clientSecret: 'local-fixture'
  });
  karate.configure('headers', { Authorization: 'Bearer ' + auth.accessToken });
  return { baseUrl: url };
}
