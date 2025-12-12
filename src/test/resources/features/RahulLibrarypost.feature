Feature: validating the rahulshetty library concepts

Background:
    Given url 'http://216.10.245.166'
   #* def bookPayload = call read('classpath:Utils/AddBookpayload.js') { Isbn: '123', Aisle: '456', Author: 'John' }


@addbook
Scenario Outline: validating the adding of the books functinality 
    * def bookPayload = call read('classpath:Utils/AddBookpayload.js') { Isbn: '<Isbn>', Aisle: '<Aisle>', Author: '<Author>' }
    Given path "Library/Addbook.php"
    And request bookPayload
    When method post
    Then status 200
    * print response
    * print 'Book with ID', response.ID

    # Call GetBook feature to fetch book details
    * def bookID = response.ID
    * print bookID
    * def getBookResult = call read('classpath:features/GetBookdetails.feature') { bookID:bookID }
    * print getBookResult

    # Check the author field exists in the fetched book
     * match getBookResult.result[0] contains { author: '#notnull' }

Examples:
 |Isbn | Aisle | Author        |
  | 7  | 9  | gg   |