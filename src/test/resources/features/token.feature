Feature: Token input validation
  Background:
    * url baseUrl

  Scenario: v1 rejects an empty grant type
    Given path 'oauth', 'v1'
    And form fields { client_id: 'local', client_secret: 'fixture', grant_type: '' }
    When method post
    Then status 400

  Scenario: v2 accepts the form bean fields
    Given path 'oauth', 'v2'
    And form fields { clientId: 'local', clientSecret: 'fixture', grantType: 'client_credentials' }
    When method post
    Then status 200
    And match response.access_token == '#regex [A-Za-z0-9_-]{32}'

  Scenario: v2 rejects an incomplete form
    Given path 'oauth', 'v2'
    And form fields { clientId: 'local', grantType: 'client_credentials' }
    When method post
    Then status 400
