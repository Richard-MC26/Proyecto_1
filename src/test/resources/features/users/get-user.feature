Feature: Obetener usuario

Background:
* url baseUrl

@smoke @users

Scenario: Obtener usario existente

Given path '/user/2' 
When method GET
Then status 200
And match response.data.id == 2


