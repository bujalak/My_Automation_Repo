	Feature: validating the JIRA API
	
	Background:
	    Given url 'https://bujalakiran123.atlassian.net/'
	     * def commonHeaders =
	"""
	{
	  "X-Atlassian-Token": "no-check",
	  "Accept": "application/json",
	  "Content-Type": "application/json"
	}
	"""
	    * def raw = 'bujalakiran123@gmail.com:ATATT3xFfGF0ghQcI7eMNyFKtrA3282H7mYUtvgixUeHDOlS3kb0bWlQWWOJE2Z9omVQcDYVmg3GYucF1fZSVFQO-yJVM1mZ3yU68t6IBbZaWzL1DGrKoh_5pl5p0RuYwa54dAsK1blHVZAmNvFCMYZNojKXn4ZVr7UtDRPpKNjhOB0ZfbS2HME=92CA475E'
	    * def credentials = java.util.Base64.getEncoder().encodeToString(raw.getBytes('UTF-8'))
	    * def allHeaders = commonHeaders
	    * allHeaders.Authorization = 'Basic ' + credentials
	    * def commentbody = read('classpath:payloads/taskpayload.json')
	    * def data = call read('classpath:features/sample.feature')
	    * def taskkey = data.taskkey
	    * print data.taskkey
	   
	@update
	Scenario: Adding the comments to a task
	
	Given path 'rest/api/3/issue', taskkey, 'comment'
	And headers allHeaders
	And request commentbody
	When method post
	Then status 201
	* print response
	# verify response
	* match response.body.content[0].content[0].text == "This is a formatted comment from external JSON!"
	   
