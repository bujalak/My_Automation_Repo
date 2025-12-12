Feature: Validate the Spotify user access

Background:
* def OAuthtoken = callonce read('classpath:commonfeatures/SpotifyAuth.feature')

Given url "https://api.spotify.com"

@playlist
Scenario: To get the specific user playlists of the users

Given path "/v1/me/playlists"
And header Authorization = 'Bearer '+ OAuthtoken.accesstoken
* print OAuthtoken.accesstoken
When method get
* print response
* def playlist = response.items
# getting the playlist name from the terminal
* def playlistername = karate.properties['playlistName']
* def filteredid = karate.filter(playlist, function(x){return x.owner.display_name=='kiran'})
* print filteredid
* def specificid = filteredid[0].id
* print specificid
* print playlist[0]

# To get the device id 

@getdevice
Scenario: To get the device id and play a song

# Step 1: Get available devices
Given url 'https://api.spotify.com'
And path 'v1/me/player/devices'
And header Authorization = 'Bearer ' + OAuthtoken.accesstoken
When method get
Then status 200
* print response

# Step 2: Extract the first device ID
* def deviceid = response.devices[0].id
* print 'Device ID:', deviceid

# Step 3: Play a song on the device
Given url 'https://api.spotify.com'
And path 'v1/me/player/play'
And param device_id = deviceid
And header Authorization = 'Bearer ' + OAuthtoken.accesstoken
And header Content-Type = 'application/json'
And request { uris: ['spotify:track:0TOFx5FgSeGraOIlJtIOKS'] }
When method put
Then status 204
* print 'Play response:', response


