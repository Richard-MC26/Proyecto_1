Feature: Actualizar usuario
Background:
* url baseUrl
* def updatePayload = read('classpath:payloads/users/updateUser.json')

@regression @users


Scenario: Actualizar usuario
Given path '/users/2'
And request updatePayload 
When method PUT
Then status 200
And match response.job == updatePayload.job
