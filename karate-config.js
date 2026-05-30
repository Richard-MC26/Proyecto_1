function fn() {

  var config = {};

  config.baseUrl = 'https://reqres.in/api';

  karate.configure('headers', {
    'Content-Type': 'application/json',
    'x-api-key': 'reqres_73846a36f02a4e8ba306524e2e8d2f96'
  });

  return config;
}  