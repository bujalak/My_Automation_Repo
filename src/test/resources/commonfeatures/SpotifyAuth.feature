Feature: Fetching the token for Spotify Api testing

@token
Scenario: To get the client token for performing actions in playlist
#* def granttype = 'authorization_code'
* def granttype = 'refresh_token'
* def refreshauthcode = 'AQD-edv0RFwl51BJLOpeflHL1suDnkhqd3Pqc5018nq2rSLhz0s36OBim5Ytao_qQreXOt5dpBXxqXRa4obHgUBQESPjORzV43Lnfti_MdCEy9Hue0PSqrqber_X5ua0azQ'
* def clientId = '374579f7721b492b9810b0c928241097'
* def clientSecret = 'c31f689f90094a07b6411ecbef0c05b0'
* def redirecturl = 'https://example.com/callback'
* def encoded = java.util.Base64.getEncoder().encodeToString((clientId + ':' + clientSecret).getBytes())

Given url 'https://accounts.spotify.com/api/token'
And header Authorization = 'Basic '+encoded
And header Content-Type = 'application/x-www-form-urlencoded'
And form field grant_type = granttype
#And form field code = refreshauthcode
And form field refresh_token  = refreshauthcode
#And form field redirect_uri = redirecturl
When method post
Then status 200
* print response
* def accesstoken = response.access_token;
#def result = { access_token: response.access_token }