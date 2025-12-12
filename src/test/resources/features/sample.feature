Feature: validating the JIRA API

Background:
    Given url 'https://bujalakiran123.atlassian.net/'

@create
Scenario:
    * def raw = 'bujalakiran123@gmail.com:ATATT3xFfGF0ghQcI7eMNyFKtrA3282H7mYUtvgixUeHDOlS3kb0bWlQWWOJE2Z9omVQcDYVmg3GYucF1fZSVFQO-yJVM1mZ3yU68t6IBbZaWzL1DGrKoh_5pl5p0RuYwa54dAsK1blHVZAmNvFCMYZNojKXn4ZVr7UtDRPpKNjhOB0ZfbS2HME=92CA475E'
    * def credentials = java.util.Base64.getEncoder().encodeToString(raw.getBytes('UTF-8'))
    
    * def commonHeaders =
"""
{
  "X-Atlassian-Token": "no-check",
  "Accept": "application/json",
  "Content-Type": "application/json"
}
"""

* def allHeaders = commonHeaders
* allHeaders.Authorization = 'Basic ' + credentials

    Given path '/rest/api/3/issue'
   And headers allHeaders
     And request
    """
    {
      "fields": {
        "project": {
          "key": "SCRUM"
        },
        "summary": "Sub-task created via API",
        "issuetype": {
          "id": "10002"
        },
        "parent": {
          "key": "SCRUM-7"
        }
      }
    }
    """

    When method post
    Then status 201
    * print response
    * print response.id
    * def taskkey = response.key
    * print taskkey
