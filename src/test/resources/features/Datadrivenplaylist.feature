Feature: Validate the Spotify playlists

Background:
* def OAuthtoken = callonce read('classpath:commonfeatures/SpotifyAuth.feature')

Given url "https://api.spotify.com"

@playlistdata
Scenario Outline: To add the songs to the playlist
  #* def playlistId = playlist_id
  * def trackId = track_id
   * def data = read('classpath:payloads/playlist.csv')
   * def makePayload = function(id){ return { uris: ['spotify:track:' + id] } }
   * def req = makePayload(trackId)
   * print req
   
   * print data
   * print trackId
  * print 'CSV values → playlist_id=', playlist_id, ', track_id=', track_id
Given path 	'/v1/playlists/'+playlist_id+'/tracks'
And header Authorization = 'Bearer '+ OAuthtoken.accesstoken
* print OAuthtoken.accesstoken
#And request { uris: ['spotify:track:#(trackId)'] }
And request req
When method post
Then status 201
* print response
* print responseHeaders
Examples:
|read('classpath:payloads/playlist.csv')|

