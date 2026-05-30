Feature: Crear usuario (POST)

Background:
  * url baseUrl

Scenario: Crear usuario exitosamente
  Given path '/users'
  And request read('classpath:payloads/users/createUser.json')
  When method POST
  Then status 201
  And match response.name == 'morpheus'
  And match response.job == 'leader'
  And match response.id != null
