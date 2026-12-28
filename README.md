# VECTOR_VR (2026)
vr app for my physics summative (sph4ur)

## tech stack
- meta quest 2
- godot v4.4.1 stable
- adb for installing onto headset

## setup
the "Godot OpenXR Vendors" addon isn't included in this repo, so you have to download it yourself:
1. open the project in godot and go to the AssetLib tab
2. search for "OpenXR Vendors", then download and install it (it should end up in `addons/godotopenxrvendors/`)
3. restart the editor

## screenshots

### the map
![map](screenshots/map.png)
![map, second view](screenshots/map2.png)

### tablet with cheat sheet at the back
![tablet front](screenshots/tablet-front.png)
![tablet back](screenshots/tablet-back.png)

### pause time, throw the ball around!
![paused](screenshots/paused1.png)
![paused, second view](screenshots/paused2.png)

### slow down time
![slowed](screenshots/slowed.png)

### normal vector responds to surface
![normal force](screenshots/normal-force.png)

## features
- walk around a simple map with a cool skybox
- whizz a ball around, see its velocity and force vectors in real time
- too fast? slow down time, or heck, even stop it entirely
- use the data tablet to get the exact values, use them to model situations and learn about physics

## inspo
- didnt want to build anything physical for my physics summative (buy materials, store, etc)
- wanted to learn how to work with vr

## shoutouts / resources
- used this guys (the goat btw) template to get the vr export template: https://soapspangledgames.com/godot/BasicVR.zip
- xr toolkit was an addon i used, got in on godot's assetlib page
- cool guy on yt helped with learning / implementing a bunch of features in vr: https://www.youtube.com/@MuddyWolf
