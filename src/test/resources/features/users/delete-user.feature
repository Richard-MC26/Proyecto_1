Feature: Elimnar usuario

Background:
  * url baseUrl

@regression @users
Scenario: Eliminar usuario

  Given path '/users/2'
  When method DELETE
  Then status 204















