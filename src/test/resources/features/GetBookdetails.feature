Feature: Get book details

Background:
    Given url 'http://216.10.245.166'

Scenario: Fetch book by ID
    #* def bookid = __arg.bookID
    #* print bookid
    * print bookID

    Given path 'Library/GetBook.php'
    And param ID = bookID
    When method get
    Then status 200
    * print 'Book Details Response:', response
    * def result = response
