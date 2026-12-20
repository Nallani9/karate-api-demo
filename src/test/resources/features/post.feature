Feature: users api functional tests (get-users-list)

  Background:
    * url baseUrl + '/get-users-list'

  Scenario: Test Get users list happy path
    And headers {'AppId': '123456', 'AppName': 'TestApp', 'id': 'karate-functional-test', 'REQ-ID': 'karate-functional-test'}
    And request {'users': ['userId1']}
    When method post
    Then status 200
    And match response.users[0] == 'userId1'
    And match response.users[0] contains 'user'

  Scenario: Test Get user list for missing required headers
    * configure headers = null
    And request {'users': ['userId1', 'userId2']}
    When method post
    Then status 400

  Scenario: Test Get user list for missing AppId Header
    And request {'users': ['userId1', 'userId2']}
    And headers { 'AppName': 'TestApp', 'id': 'karate-functional-test', 'REQ-ID': 'karate-functional-test'}
    When method post
    Then status 400

  Scenario: Test Get user list for missing AppName Header
    And headers { 'AppId': '123456', 'id': 'karate-functional-test', 'REQ-ID': 'karate-functional-test'}
    And request {'users': ['userId1', 'userId2']}
    When method post
    Then status 400

  Scenario: Test Get user list for missing id & REQ-ID Headers
    And headers {'AppId': '123456', 'AppName': 'TestApp'}
    And request {'users': ['userId1', 'userId2']}
    When method post
    Then status 400

  Scenario: Test Get user list for missing input body
    And headers {'AppId': '123456', 'AppName': 'TestApp', 'id': 'karate-functional-test', 'REQ-ID': 'karate-functional-test' }
    When method post
    Then status 415

  Scenario: Test Get user list for empty input userId's
    And headers {'AppId': '123456', 'AppName': 'TestApp', 'id': 'karate-functional-test', 'REQ-ID': 'karate-functional-test' }
    And request {'users': []}
    When method post
    Then status 200
    And match response.users == []
