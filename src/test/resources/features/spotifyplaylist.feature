Feature: Validate the Spotify user access

Background:
* def OAuthtoken = callonce read('classpath:commonfeatures/SpotifyAuth.feature')
* def filteredid = callonce read('classpath:features/Spotify.feature')
* def playlistid = filteredid.specificid
* print playlistid
Given url "https://api.spotify.com"

@userplaylist
Scenario: To get the playlists of the users

Given path "/v1/playlists",playlistid
And header Authorization = 'Bearer '+ OAuthtoken.accesstoken
* print OAuthtoken.accesstoken
When method get
* print response
Then status 200
