Feature: To test the chatgpt openAi

Background:
 Given url "https://api-inference.huggingface.co/models/EleutherAI/gpt-neo-125M"
 
 
 @chatAi
Scenario: Validate the messages from the chat

#Given path 'https://api-inference.huggingface.co/models/gpt2'
And request { "inputs": "Tell me a joke about software testers" }
  When method Post
  * print openaikey
  Then status 200
  * print response
  