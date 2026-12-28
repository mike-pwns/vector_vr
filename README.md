**note:** this project is part of my 'carryover' projects, meaning they were written a while ago. I just sanitized this project and put it on this public GitHub profile. Point is, this README may not be as detailed or accurate as from my contemporary projects.

# VECTOR_VR (WINTER 2025, CARRIED OVER WINTER 2026)

![map](screenshots/map.png)

This was just a vr app for my physics summative in high school. Last time i ever had to take physics. Honestly i really really really really loved physics that year. Generally my experiences with natural sciences were rocky - but this year specifically, it was like one of if not my favourite class. A lot of bs, learning, and a very laid back experience - ill be nostalgic for this class.

## tech stack
- meta quest 2
- godot v4.4.1 stable (when building)
- adb for installing onto headset
- claude (i think this was the first project i used claude for.. ever!!! *free verstion\* )

## what this is

Pretty much, you put on a meta quest 2 and you're suddenly back in school! Well, kind-of.. But don't worry!!!!! No assignments or tests or anything, this is the kind of school where fun and games is all there is! This was (as i mentioned) a summative project for my physics class. The prompt was something along the lines of (if i remember correctly):

> Make something using concepts you learned in the course. (+ make with a clear purpose / goal, ie something humanitarian)

The last part I don't remember exactly, but it was something like that, not just "make whatever". And if you didn't want to make your own contraption, you needed to make a catapult and fulfill (some frankly very boring) requirements/specifications.

Anyways, you (probably) know me, being a software geek and a not-so-much-hardware geek, the thought process of "get materials, and physically build the thing.. zzzzzzzz" yeah, good luck trying to get me to do all that!! So me, being a genius, I thought "how do i NOT do all that, but still have fun doing this?"

Software, duh. What I love about this crap is that everything you need is already in your hands (metaphorically speaking, as long as you're connected to the internet, and your project is a reasonable application, ie doesnt need a supercomputer). With that thought, I thought about what can i make that would actually be interesting (ie i can learn stuff and not be bored) whilst not being so hard that i cant program it?

And thats how I stumbled on this: vectors in 3d are not complicated whatsoever (although it is possible for people to get confused by them when they're first learning it, thats normal), and I just so happened to have a VR headset on hand (and I wanted to make something for it for a while, but just didn't have a good opportunity to).. so bim bam boom, we got   this project.

Sidenote: *programming* 3d vectors is hard. *when you dont yet know how to deal with 3d vectors mathematically.. So yeah i was kinda effed with that. Thank you artificial intelligence for supplying intelligence i had yet to- whatever

The humanitarian objective from the assignment statement? Yeah sorry guys I'm no saint, I just made some bs up about kids in underfunded schools who may benefit from a visualization in 3d as a learning resource to 'really understand'  what 3d vectors looked like. (Now that i think about it, i was inspired by the idea of visualizing forces with everyday objects.. I think that was the initial idea, but then i ended up simplifying it to just a ball.. Like you reading this, imaging the things in the room you're in, imagine seeing the forces in real time and velocities and all that, youd think you're in a movie or something. Yeah sorry i cant think of how to describe my vision in the epic way it came to me XD)

Of course, I tried to frame it as something serious instead of some "bs", but if the reader of my proposal actually thought about my reasoning instead of skimming over it, they'd understand that it is flawed in a multiple senses. Mainly "underfunded" and "VR". 

In the moment I was thinking of it more in a library-sense, where a library in the middle of who knows where has one VR headset for the whole town, and some kid decides hes curious about physics, goes to the library, uses this program, and becomes the next einstein (or whatever - this is just what happens in the movies).

Teacher honestly didn't seem to care about the humanitarian aspect when I was pitching the idea, he just liked that I was enthusiastic about the idea, so I was allowed to make this. Goat teacher, for privacy won't mention them here.

There's also the analysis aspect of it - just like the labs we had in class then, you should be able to simulate situations and note data. I made this virtual classroom based on my actual classroom, and I added a tablet. Note, the gravity is accurate to earth's with the whole 9.8m/s^2 acceleration. There's also features for pausing and slowing time to investigate change in slow motion, take notes, etc.

Too bad I won't take more physics. "Take more in uni" you might be thinking - hell no, its like gambling - i might have a good experience with it, or ill have a horrible one. I'll leave the casino of natural sciences on a win.

## features
- walk around a simple map with a cool skybox
- whizz a ball around, see its velocity and force vectors in real time
- too fast? slow down time, or heck, even stop it entirely
- use the data tablet to get the exact values, use them to model situations and learn about physics!!

## screenshot goodies

### the map (based on classroom I studied in)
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


## setup / running this (for physics enthusiasts)

you'll need:
- a quest 2 (3 and pro are ticked in the export settings too, but i only ever tried it on a 2)
- a usb cable, and [developer mode](https://developers.meta.com/horizon/documentation/native/android/mobile-device-setup/) turned on in the headset
- godot 4 + its android export templates
- the android sdk, jdk 17 and adb (godot's [android export guide](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html) walks you through this, its a bit of a pain ngl)

### 1. get the project
```bash
git clone https://github.com/mike-pwns/vector_vr.git
```
then open godot, hit import, and pick `vector_vr/VectorVR/project.godot`

### 2. get the missing addon
the "Godot OpenXR Vendors" addon isn't in this repo (licensing stuff), so you gotta grab it yourself:
- go to the AssetLib tab in godot
- search "OpenXR Vendors", download it, install it (it should end up in `addons/godotopenxrvendors/`)
- restart the editor

### 3. build that thang!!
- `Project > Install Android Build Template`
- `Project > Export > Android > Export Project`, save it as `VectorVR.apk` (leave "export with debug" on, otherwise you need your own signing key)

### 4. put it on the headset
plug it in, put the headset on and accept the usb debugging popup, then from wherever you saved the apk:
```bash
adb devices                    # your quest should show up here
adb install -r VectorVR.apk
```
it'll be in your app library under "unknown sources". and... run it!

### controls
| | left hand | right hand |
|---|---|---|
| **stick** | walk | turn |
| **trigger** | slow time | pause time |
| **top button** | (Y) tablet to your hand | (B) ball to your hand |
| **grip** | grab stuff | grab stuff |

## takeaways
- I love university: in high school the semester would end in some awkward time at the end of January.. So the winter break was really just "study your butt off for exams, or forget everything". In other words, there was always something to do on break.. But in uni? Bahahhahahaaha nope! I finished my courses, and courses START in january!! Love it!!!!!
- things can be interesting if you research them yourself, like I learned about clipping and how it works in video games because i had this issue. I looked into it, did some napkin math, and fixed it!! It was super fun, and details are in the submission/design doc.

## shoutouts / resources
- used this guys (the goat btw) template to get the vr export template: https://soapspangledgames.com/godot/BasicVR.zip
- xr toolkit was an addon i used, got in on godot's assetlib page
- cool guy on yt helped with learning / implementing a bunch of features in vr: https://www.youtube.com/@MuddyWolf
- shoutout to my physics teacher <3
