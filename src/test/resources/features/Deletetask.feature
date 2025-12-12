Feature: validating the JIRA API

Background:
  * print karate.config
    Given url karate.config.baseUrl
    * def allHeaders = karate.config.commonHeaders
    * def commentbody = read('classpath:payloads/taskpayload.json')
    * def data = call read('classpath:features/sample.feature')
    * def taskkey = data.taskkey
    * print data.taskkey
   
@delete
Scenario: Adding the comments to a task

Given path 'rest/api/3/issue', taskkey
And headers allHeaders
When method delete
Then status 204
* print response
# verify response
   
