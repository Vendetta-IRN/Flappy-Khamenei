Flappy Khamenei

A satirical Flappy Bird-style browser game where you dodge rockets instead of pipes. It includes explosion effects, pixel-accurate collision, random rocket obstacles and a fixed image background.

Made by Vendetta IRN.

Features

• Three rocket obstacle images: rocket1.png, rocket2.png, rocket3.png
• Random rocket selection for each obstacle
• Pixel-accurate collision, so transparent parts of rocket images do not count as obstacles
• Explosion effects with fire, smoke, sparks, debris, shockwaves, screen shake and slow motion
• Fixed background loaded from bg.png
• Progressive difficulty as the score increases
• High score saved in the browser
• Pause, mute, medals and game-over screen
• Mouse, touch and keyboard support
• Built with plain HTML, CSS and JavaScript
• No external libraries required

Controls

Input	Action
Space	Flap
Arrow Up	Flap
W	Flap
Enter	Flap
Click or tap	Flap
P or Escape	Pause or resume
M	Mute or unmute

Files

Keep all files in the same folder:

File	Purpose
index.html	Main game file
start-server.bat	One-click local server for Windows
bird.png	Player sprite
rocket1.png	Rocket obstacle
rocket2.png	Rocket obstacle
rocket3.png	Rocket obstacle
bg.png	Background image
start.mp3	Start sound
lose.mp3	Game-over sound
game.mp3	Background music

If an image or sound file is missing, the game will use fallback graphics or generated sounds where possible.

How to Run

Windows

Double-click:

start-server.bat

The server will start automatically and open the game in your browser.

It usually opens at:

http://localhost:8000/index.html

If port 8000 is busy, it will try the next available port up to 8020.

Close the server window to stop the game server.

Python Alternative

If you prefer using Python, open a terminal in the game folder and run:

python -m http.server 8000

Then open:

http://localhost:8000/index.html

GitHub Pages

The game can also run on GitHub Pages or any normal static web host.

Why a Local Server Is Needed

The game checks the transparency of the rocket PNG files to make collision more accurate.

Browsers block this pixel-reading feature when the game is opened directly with a file:// path.

If you open index.html directly, the game may still run, but collision can fall back to rectangle-based detection. That means transparent parts of rocket images may incorrectly count as obstacles.

For the best result, always run the game through start-server.bat or a local server.

High Score

The high score is saved in the browser using localStorage.

Storage key:

flappy_best

Important notes:

• The score stays on the same computer and browser
• It is not uploaded anywhere
• Different addresses or ports have separate scores
• localhost:8000 and localhost:8001 are treated separately
• Clearing browser site data will reset the score
• Incognito or private windows may not keep the score after closing

Customisation

Gameplay values are inside the BASE object in index.html.

Setting	Meaning
gravity	Downward force on the bird
jump	Flap strength
speed	Starting obstacle speed
gap	Space between top and bottom rockets
pipeW	Rocket width
spacing	Distance between obstacles
groundH	Ground height
birdR	Bird collision radius
birdSize	Bird image size

To change the visuals, replace the image files while keeping the same names.

Recommended asset style:

• bird.png: square PNG with transparent background
• rocket1.png, rocket2.png, rocket3.png: vertical PNGs with transparent background
• bg.png: high-resolution background image
• Rocket images should have little empty padding around them
• Rocket images should have similar proportions for consistent gameplay

Troubleshooting

Problem	Fix
Game does not start	Check the red error box at the bottom of the game screen or open the browser console with F12
Images do not appear	Make sure the file names and extensions are correct
Rocket transparent parts still count as hits	Run the game with start-server.bat, not by opening index.html directly
No sound	Click or tap once first, because browsers block audio before user interaction
High score disappeared	You may have opened the game on a different port, address or browser
Background does not show	Make sure bg.png is in the same folder as index.html

Publish on GitHub Pages

1. Create a new GitHub repository.
2. Upload all game files.
3. Go to repository Settings.
4. Open Pages.
5. Under Build and deployment, choose Deploy from a branch.
6. Select the main branch and the /root folder.
7. Save the settings.
8. Wait for GitHub Pages to publish the site.

Your game will be available at:

https://USERNAME.github.io/REPOSITORY-NAME/

start-server.bat is only needed for local Windows testing. It is not required for GitHub Pages.

Disclaimer

This game is a satirical browser game made for entertainment purposes.

It is not affiliated with, endorsed by or connected to any person, organisation, government or political group referenced by its title, visuals or text.

License

No license has been selected yet.

If you want other people to reuse, modify or share the code, add a LICENSE file to the repository.

MIT License is a common option for small web games.

Make sure you have permission to publish all images, music and sound effects included in the repository.

Credits

Created by Vendetta IRN.
