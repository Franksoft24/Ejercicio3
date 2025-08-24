function fn() {
  var env = karate.env; // get system property 'karate.env'
  karate.log('karate.env system property was:', env);
  if (!env) {
    env = 'qa';
  }
  var config = {
    env: env,
    myVarName: 'someValue',
    pagePath: '',
    apiKey: ''
  }
  if (env == 'dev') {
       config.pagePath = 'https://reqres.in',
       config.apiKey = 'reqres-free-v1'
    // customize
    // e.g. config.foo = 'bar';
  } else if (env == 'e2e') {
       config.pagePath = ''
       config.apiKey = ''
    // customize
  } else if (env == 'qa') {
       config.pagePath = 'https://petstore.swagger.io/v2',
       config.apiKey = 'test_beginer'
  }
  return config;
}