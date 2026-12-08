function fn() {
  var config = {
    baseUrl: 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
  };
  // El servidor gratuito de Render puede tardar en responder la primera vez
  karate.configure('connectTimeout', 60000);
  karate.configure('readTimeout', 60000);
  return config;
}
