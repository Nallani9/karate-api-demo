Feature: user metadata api functional tests (get-user)

  Background:
    * url baseUrl

  Scenario: Test Get user happy path
    Given path '/get-user'
    And headers { 'AppId': '123456', 'AppName': 'TestApp', 'id': 'karate-functional-test', 'REQ-ID': 'karate-functional-test', 'userId': 'test'}
    When method get
    Then status 200
    And match response.user contains 'test'

  Scenario: Test Get user for missing required headers
    * configure headers = null
    Given path '/get-user'
    When method get
    Then status 400

  Scenario: Test Get user for missing AppId Header
    Given path '/get-user'
    And headers { 'AppName': 'TestApp', 'id':'karate-functional-test', 'REQ-ID': 'karate-functional-test', 'userId': 'login'}
    When method get
    Then status 400

  Scenario: Test Get user for missing AppName Header
    Given path '/get-user'
    And headers {'AppId':'123456', 'id': 'karate-functional-test', 'REQ-ID': 'karate-functional-test', 'userId': 'login'}
    When method get
    Then status 400

  Scenario: Test Get user for missing id & REQ-ID Headers
    Given path '/get-user'
    And headers { 'AppId': '123456', 'AppName': 'TestApp', 'userId': 'login'}
    When method get
    Then status 400
