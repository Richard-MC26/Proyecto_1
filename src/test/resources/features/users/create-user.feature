Feature: Crear usuario (POST)

Background:
  * url baseUrl
  * def createUserPayload = read('classpath:payloads/users/createUser.json')


@smoke @users
Scenario: Crear usuario exitosamente
Given path ' /users' 
And request createUserPayload
When method POST
Then status 201
And match response.name == createUserPayload.name
And match response.job == createUserPayload.job
And match response.id != null
And match response == 

  """
  {
    name: '#string',
    job: '#string',
    id: '#string',
    createdAt: '#string'
  }
  """
And assert responseTime<2000


