<h1>Mapmaker</h1>

<p>

![mapmaker-screenshot](https://user-images.githubusercontent.com/3913623/228690592-ddad3967-08c7-4065-8e6c-3c78510818f2.png)
 <br/>
  <strong><i>APX Mapmaker by Stephen W. Hall</i></strong>

</p>
<i>When using Mapmaker with <a href="https://www.virtualdub.org/altirra.html">Altirra</a>, use the ATARI 400/800 configuration with ATARI BASIC Version B.</i>
  
<h2>Introduction</h2>

<h3>Overview</h3>

<p><a href="http://www.atarimania.com/game-atari-400-800-xl-xe-mapmaker_3141.html">Mapmaker</a> is an easy-to-use utility to help you create multiscreen displays using redefined, BASIC Graphics mode 2 characters. To create a map, you first define the dimensions of the total display area, and then you enter characters from the computer keyboard. Mapmaker acts as an easel upon which you can try out different combinations of shapes by displaying them on the screen. The program's fine scrolling feature allows smooth movement from one part of your map to another by using either a Joystick Controller or the directional arrows on the computer keyboard. Mapmaker comes with an all-purpose character set of map elements. However, you can use a separate character editor to create your own mapping characters and then produce an infinite variety of displays with Mapmaker. The program supports four character colors, plus a background color, and the package contains an easy-to-use facility for changing the playfield color registers. When you complete a map, the program saves your file on diskette.</p>

<h3>Required Accessories</h3>
<ul>
<li>32K RAM</li>
<li>ATARI 810 Disk Drive</li>
<li>ATARI BASIC Language Cartridge</li>
</ul>

<h3>Optional Accessories</h3>
<ul>
  <li><a href="http://www.atarimania.com/utility-atari-400-800-xl-xe-instedit_28871.html">Instedit</a> (APX-10060 or APX-20060) or other compatible character set editor</li>
<li>One ATARI Joystick</li>
</ul>

<h3>Using Mapmaker With Other Programs</h3>
<p>Mapmaker is written in ATARI BASIC, with liberal use of machine language routines accessed by the USR function. In particular, Mapmaker uses page six of memory. Therefore, don't use Mapmaker with another program using page six. (If you're not fmiliar with the concept of pages in memory, you probably have nothing to worry about.)
  
<h2>Getting Started</h2>

<h3>Duplicating The Files Onto Another Diskette</h3>

<p>Mapmaker is a disk-based, and uses or creates four seperate diskette files in to process of creating a screen display. For this reason, you need to copy the files MAPMAKER.BAS and SCROLL.OBJ onto another diskette before using the program. First-time users should duplicate the entire diskette to transfer the character set file (ALLPRPS.SET) and the demonstration file (DEMO.MAP) along with the program files.</p>

<h3>Loading Mapmaker Into Computer Memory</h3>

<p>1. Insert the ATARI BASIC Language Cartridge in the cartridge slot of your computer.</p>
<p>2. If you plan to use the Joystick Controller, plug it into the first controller jack of your computer console.</p>
<p>3. Turn on your disk drive.</p>
<p>4. When the BUSY light goes out, open the disk drive door and insert the Mapmaker diskette with the label in the lower right-hand corner nearest to you.</p>
<p>5. Turn on your computer and your TV set.</p>
<p>6. When the READY prompt displays on your TV screen, type</p>

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<code>RUN "D:MAPMAKER.BAS"</code>

<p>&nbsp;&nbsp;&nbsp;&nbsp;and press the RETURN key. The screen will clear, and then the message</p>

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<code>PROGRAM INITIALIZATION</code>

<p>&nbsp;&nbsp;&nbsp;&nbsp;displays. The computer will access the diskette several times.</p>

<p>7. If this is your first look at Mapmaker, no messages relating to character set files will display. Later, when you have more than one character set file on diskette, the program will ask you which character set you want to load. When only one character set is on the diskette, the program loads it automatically.</p>
<p>8. Then the prompt</p>

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<code>Create a new map, or Load an existing map?</code>

<p>&nbsp;&nbsp;&nbsp;&nbsp;displays. Type C to create a new map or L to load an existing one into memory.</p>

<i>Note. If you're a new user of Mapmaker, go to the next section, titled "Demonstrating Mapmaker", at this point.)</i>

<p>Responding L tells the computer to scan the diskette for MAP files. If it finds just one, it loads the file automatically. If it finds two or more, the program asks you which file you want to load.</p>

<p>Mapmaker than loads in your specified file and goes into EDIT mode.</p>

<p>Responding C tells the computer to set up memory for a new map. The program ask you for the dimensions of the display area, measured in characters. Width can range from 22 to 128 characters and must be an even number (odd numbers are automatically rounded down). Height can reange from 13 to 255 characters. The only other limitation on height is that it can't exceed a value which, when multiplied by width, equals more than 4K (4096 bytes). On systems with 40K or more of computer memory, the maximum display area is 8K (8192 bytes). The computer will substitute legal values for any values entered that aren't within the acceptable ranges. If these legal values aren't adequate for your purposes, reconsider the layout of your map project.</p>

![mapmaker-48-48-new-map](https://user-images.githubusercontent.com/3913623/228865430-c6634cfa-da74-40f4-8e96-643f098aaee1.png)
<br/>
<strong><i>New Blank 48x48 Map</i></strong>

<p>Upon receiving the display dimensions, the program switches to the display and draws a border around it. Mapmaker loads in the scrolling routine from diskette and then goes into EDIT mode.</p>
  
<h2>Demonstrating Mapmaker</h2>

<h3>Loading In The Demonstration Map</h3>  

<p>Be sure you duplicate all the Mapmaker files into another diskette before proceeding. Then, following the instructions, in "Getting Started" up to step 8, you should now be looking at the screen displaying the message "PROGRAM INITIALIZATION" and "Create a new map, or Load an existing map?" At this point, press the "L" key to instruct Mapmaker to load a MAP file from diskette that demonstrates a map created with Mapmaker. The program then automatically loads and displays the DEMO.MAP. The upper left corner of the map fills the screen, and the entire map is read into display areas not currently visible. Next, Mapmaker reads in a machine language file (named SCROLL.OBJ) containing the fine scrolling routine. A cursor is blinking in the upper left corner of the display. The lower right of the screen contains a set of X and Y coordinates and the status of the I (INVERSE video) flag, which is currently OFF. The current cursor coordinates are 0,0.</p>

<h3>Moving Around The Display</h3>  

<p>First we'll move the cursor. If you want to use the Joystick Controller to move the cursor across the display, move the joystick in the direction of the desired cursor movement. Or, you can use the arrow keys (pressing the CTRL key isn't necessary) on the keyboard to move the cursor. The cursor shifts position at the same time that the cursor coordinates change to reflect the new location of the cursor. Don't move the cursor off the edge of the screen just now.</p>

<p>You can turn the cursor off, and incidentally remove the readout in the lower right. Press the SELECT key. Now the display is "clean." This allows viewing without the distraction and clutter of the editing aids.</p>

![mythical kingdom](https://user-images.githubusercontent.com/3913623/228872287-828fc071-2a1f-4353-a439-c04c800a6e5c.png)
<br/>
<strong><i>Somewhere In The Mythical Kingdom (DEMO.MAP) With Editing Aids Off</i></strong>

<p>Now, let's look at the whole map. Press and hold down the trigger button on the joystick, and pull the joystick toward you. This moves the screen "window" down the display. (You could also say that the display moves up. For scrolling, we always pay attention to the direction of window movement, not display movement.) To move the window under keyboard control, hold down the SHIFT key and press the down-arrow. Now, push the joystick to the  right, or press the right-arrow to move the window to the right. You can move the window in any direction under joystick or keyboard control. This is called scrolling. The smooth movement of the window is called "fine" scrolling. The scrolling stops when the window arrives at the edge of teh display. Examine the map. You're looking at at a map of a mythical kingdom. With Mapmaker, you can make a map just like this.</p>

<h3>Making A Map</h3>  

<p>Let's find out how it's done. Press the SELECT key again. Do you see the cursor? If it isn't on the screen already, it will be just outside the screen. Move the cursor until it appears on the edge of the screen. You may have noticed something else. The coordinates readout is now white. Press SELECT twice more; now it's black again. This black/white shift allows you to read the coordinates whether the background color is light or dark.</p>

<p>Ass you move the cursor around, notice how the cursor highlights the shape of individual map characters. This points out how a map is a set of redefined characters placed side by side. The concept is quite simple once you get used to it. Instead of letters on the screen, we have map characters --- trees, rivers, and mountains. The shapes are contained on a diskette file called ALLPRPS.SET, which loaded into the computer during PROGRAM INITIALIZATION.</p>

<p>Now, let's see how these characters are put on the screen. Position the character in an open space. The cursor is now just a blinking square. Press the START key. The cursor stops blinking. Next, press the semicolon (;) key. Voila! A tree. Press the START key again. The tree stops blinking. Now press the equal sign (=) key. Presto! Two mountains. Move the cursor away. The mountains remain, but they are blue. We want gold mountains, so position the cursor on the mountains and press the START key again. You see by now that this tells Mapmaker you want to enter a new character at the cursor location. Before you press a key, press th ATARI logo (inverse video) key. Now press the "." key. The I (INVERSE video) indicator shows ON. Move the cursor away, and !Shazam! the mountains are gold. That's all there is to it. Plug in characters at will. To remove those mountains, enter a blank character by pressing the space bar. To learn more about character sets and colors, read the sections titled "Character Sets" and "Color Registers".</p>

<h3>The Mapmaker Menu</h3>

<p>Let's look at some more Mapmaker features. Press the OPTION key to display the Mapmaker menu.</p>
