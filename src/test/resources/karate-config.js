function fn() {
	var screctkey = karate.read('classpath:payloads/clientscrects.json')

	var config={};
	config.baseUrl= 'https://router.huggingface.co';
	config.openaikey = screctkey.OpenAIKey;
	
	config.commonHeaders={
		'X-Atlassian-Token': 'no-check',
		 'Accept': 'application/json',
		 'Content-Type': 'application/json'
	};
	
	
	var raw = 'bujalakiran123@gmail.com:ATATT3xFfGF0ghQcI7eMNyFKtrA3282H7mYUtvgixUeHDOlS3kb0bWlQWWOJE2Z9omVQcDYVmg3GYucF1fZSVFQO-yJVM1mZ3yU68t6IBbZaWzL1DGrKoh_5pl5p0RuYwa54dAsK1blHVZAmNvFCMYZNojKXn4ZVr7UtDRPpKNjhOB0ZfbS2HME=92CA475E';
	var credentials = Java.type('java.util.Base64').getEncoder().encodeToString(raw.getBytes('UTF-8'));
	config.commonHeaders.Authorization = 'Basic ' + credentials;
	//karate.configure('headers',{
		//   'Authorization': 'Bearer ' + config.openaikey,
		  //    'Content-Type': 'application/json'
	//})
	
	
	return config;
}