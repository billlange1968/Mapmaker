<h1>Mapmaker</h1>

<p>

![mapmaker-screenshot](https://user-images.githubusercontent.com/3913623/228690592-ddad3967-08c7-4065-8e6c-3c78510818f2.png)
 <br/>
  <strong><i>APX Mapmaker by Stephen W. Hall</i></strong>

</p>
<i><b>Note:</b> When using <i>Mapmaker</i> with <a href="https://www.virtualdub.org/altirra.html">Altirra</a>, use the ATARI 400/800 configuration with ATARI BASIC Version B.</i>
  
<h2>Introduction</h2>

<h3>Overview</h3>

<p><i><a href="http://www.atarimania.com/game-atari-400-800-xl-xe-mapmaker_3141.html">Mapmaker</a></i> is an easy-to-use utility to help you create multiscreen displays using redefined, BASIC Graphics mode 2 characters. To create a map, you first define the dimensions of the total display area, and then you enter characters from the computer keyboard. <i>Mapmaker</i> acts as an easel upon which you can try out different combinations of shapes by displaying them on the screen. The program's fine scrolling feature allows smooth movement from one part of your map to another by using either a Joystick Controller or the directional arrows on the computer keyboard. <i>Mapmaker</i> comes with an all-purpose character set of map elements. However, you can use a separate character editor to create your own mapping characters and then produce an infinite variety of displays with <i>Mapmaker</i>. The program supports four character colors, plus a background color, and the package contains an easy-to-use facility for changing the playfield color registers. When you complete a map, the program saves your file on diskette.</p>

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

<h3>Using <i>Mapmaker</i> With Other Programs</h3>
<p><i>Mapmaker</i> is written in ATARI BASIC, with liberal use of machine language routines accessed by the USR function. In particular, <i>Mapmaker</i> uses page six of memory. Therefore, don't use <i>Mapmaker</i> with another program using page six. (If you're not fmiliar with the concept of pages in memory, you probably have nothing to worry about.)
  
<h2 id="GettingStarted">Getting Started</h2>

<h3>Duplicating The Files Onto Another Diskette</h3>

<p><i>Mapmaker</i> is a disk-based, and uses or creates four seperate diskette files in to process of creating a screen display. For this reason, you need to copy the files MAPMAKER.BAS and SCROLL.OBJ onto another diskette before using the program. First-time users should duplicate the entire diskette to transfer the character set file (ALLPRPS.SET) and the demonstration file (DEMO.MAP) along with the program files.</p>

<h3>Loading <i>Mapmaker</i> Into Computer Memory</h3>

<p>1. Insert the ATARI BASIC Language Cartridge in the cartridge slot of your computer.</p>
<p>2. If you plan to use the Joystick Controller, plug it into the first controller jack of your computer console.</p>
<p>3. Turn on your disk drive.</p>
<p>4. When the BUSY light goes out, open the disk drive door and insert the <i>Mapmaker</i> diskette with the label in the lower right-hand corner nearest to you.</p>
<p>5. Turn on your computer and your TV set.</p>
<p>6. When the READY prompt displays on your TV screen, type</p>

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<code>RUN "D:MAPMAKER.BAS"</code>

<p>&nbsp;&nbsp;&nbsp;&nbsp;and press the RETURN key. The screen will clear, and then the message</p>

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<code>PROGRAM INITIALIZATION</code>

<p>&nbsp;&nbsp;&nbsp;&nbsp;displays. The computer will access the diskette several times.</p>

<p>7. If this is your first look at <i>Mapmaker</i>, no messages relating to character set files will display. Later, when you have more than one character set file on diskette, the program will ask you which character set you want to load. When only one character set is on the diskette, the program loads it automatically.</p>
<p>8. Then the prompt</p>

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<code>Create a new map, or Load an existing map?</code>

<p>&nbsp;&nbsp;&nbsp;&nbsp;displays. Type C to create a new map or L to load an existing one into memory.</p>

<i>Note. If you're a new user of <i>Mapmaker</i>, go to the next section, titled "Demonstrating <i>Mapmaker</i>", at this point.)</i>

<p>Responding L tells the computer to scan the diskette for MAP files. If it finds just one, it loads the file automatically. If it finds two or more, the program asks you which file you want to load.</p>

<p><i>Mapmaker</i> than loads in your specified file and goes into EDIT mode.</p>

<p>Responding C tells the computer to set up memory for a new map. The program ask you for the dimensions of the display area, measured in characters. Width can range from 22 to 128 characters and must be an even number (odd numbers are automatically rounded down). Height can reange from 13 to 255 characters. The only other limitation on height is that it can't exceed a value which, when multiplied by width, equals more than 4K (4096 bytes). On systems with 40K or more of computer memory, the maximum display area is 8K (8192 bytes). The computer will substitute legal values for any values entered that aren't within the acceptable ranges. If these legal values aren't adequate for your purposes, reconsider the layout of your map project.</p>

<p>

![mapmaker-48-48-new-map](https://user-images.githubusercontent.com/3913623/228865430-c6634cfa-da74-40f4-8e96-643f098aaee1.png)
<br/>
<strong><i>New Blank 48x48 Map</i></strong>

 </p>
 
<p>Upon receiving the display dimensions, the program switches to the display and draws a border around it. <i>Mapmaker</i> loads in the scrolling routine from diskette and then goes into EDIT mode.</p>
  
<h2>Demonstrating <i>Mapmaker</i></h2>

<h3>Loading In The Demonstration Map</h3>  

<p>Be sure you duplicate all the <i>Mapmaker</i> files into another diskette before proceeding. Then, following the instructions, in "<a href="#GettingStarted">Getting Started</a>" up to step 8, you should now be looking at the screen displaying the message "PROGRAM INITIALIZATION" and "Create a new map, or Load an existing map?" At this point, press the "L" key to instruct <i>Mapmaker</i> to load a MAP file from diskette that demonstrates a map created with <i>Mapmaker</i>. The program then automatically loads and displays the DEMO.MAP. The upper left corner of the map fills the screen, and the entire map is read into display areas not currently visible. Next, <i>Mapmaker</i> reads in a machine language file (named SCROLL.OBJ) containing the fine scrolling routine. A cursor is blinking in the upper left corner of the display. The lower right of the screen contains a set of X and Y coordinates and the status of the I (INVERSE video) flag, which is currently OFF. The current cursor coordinates are 0,0.</p>

<h3>Moving Around The Display</h3>  

<p>First we'll move the cursor. If you want to use the Joystick Controller to move the cursor across the display, move the joystick in the direction of the desired cursor movement. Or, you can use the arrow keys (pressing the CTRL key isn't necessary) on the keyboard to move the cursor. The cursor shifts position at the same time that the cursor coordinates change to reflect the new location of the cursor. Don't move the cursor off the edge of the screen just now.</p>

<p>You can turn the cursor off, and incidentally remove the readout in the lower right. Press the SELECT key. Now the display is "clean." This allows viewing without the distraction and clutter of the editing aids.</p>

![mythical kingdom](https://user-images.githubusercontent.com/3913623/228872287-828fc071-2a1f-4353-a439-c04c800a6e5c.png)
<br/>
<strong><i>Somewhere In The Mythical Kingdom (DEMO.MAP) With Editing Aids Turned Off</i></strong>

<p>Now, let's look at the whole map. Press and hold down the trigger button on the joystick, and pull the joystick toward you. This moves the screen "window" down the display. (You could also say that the display moves up. For scrolling, we always pay attention to the direction of window movement, not display movement.) To move the window under keyboard control, hold down the SHIFT key and press the down-arrow. Now, push the joystick to the  right, or press the right-arrow to move the window to the right. You can move the window in any direction under joystick or keyboard control. This is called scrolling. The smooth movement of the window is called "fine" scrolling. The scrolling stops when the window arrives at the edge of teh display. Examine the map. You're looking at at a map of a mythical kingdom. With <i>Mapmaker</i>, you can make a map just like this.</p>

<h3>Making A Map</h3>  

<p>Let's find out how it's done. Press the SELECT key again. Do you see the cursor? If it isn't on the screen already, it will be just outside the screen. Move the cursor until it appears on the edge of the screen. You may have noticed something else. The coordinates readout is now white. Press SELECT twice more; now it's black again. This black/white shift allows you to read the coordinates whether the background color is light or dark.</p>

<p>Ass you move the cursor around, notice how the cursor highlights the shape of individual map characters. This points out how a map is a set of redefined characters placed side by side. The concept is quite simple once you get used to it. Instead of letters on the screen, we have map characters --- trees, rivers, and mountains. The shapes are contained on a diskette file called ALLPRPS.SET, which loaded into the computer during PROGRAM INITIALIZATION.</p>


![image](https://github.com/billlange1968/Mapmaker/assets/3913623/8127f4ec-e2ef-4b1b-9cec-9a1625de4d22)
<br/>
<strong><i>ALLPRPS.SET Loaded Into Instedit Character Set Editor By Sheldon Leemon</i></strong>

<p>Now, let's see how these characters are put on the screen. Position the character in an open space. The cursor is now just a blinking square. Press the <code>START</code> key. The cursor stops blinking. Next, press the semicolon (;) key. Voila! A tree. Press the <code>START</code> key again. The tree stops blinking. Now press the equal sign (=) key. Presto! Two mountains. Move the cursor away. The mountains remain, but they are blue. We want gold mountains, so position the cursor on the mountains and press the <code>START</code> key again. You see by now that this tells <i>Mapmaker</i> you want to enter a new character at the cursor location. Before you press a key, press th ATARI logo (inverse video) key. Now press the "." key. The I (INVERSE video) indicator shows ON. Move the cursor away, and !Shazam! the mountains are gold. That's all there is to it. Plug in characters at will. To remove those mountains, enter a blank character by pressing the space bar. To learn more about character sets and colors, read the sections titled "Character Sets" and "Color Registers".</p>

<h3>The <i>Mapmaker</i> Menu</h3>

<p>Let's look at some more <i>Mapmaker</i> features. Press the <code>OPTION</code> key to display the <i>Mapmaker</i> menu. We're back to the standard character set. The MENU contains six options. It also tells you how to use the MENU. You move the pointers by pressing SELECT. To choose an option, set the pointer on the option and press <code>START</code>. Note that <code>SELECT</code> and <code>START</code> have different functions, depending on whether you're in EDIT mode or MENU mode. If you were to press <code>START</code> now, you would return to the map. Go ahread and press it to verify what happens. Now, press <code>OPTION</code> again to return to the MENU.</p>

<p>Press SELECT a few times, so the pointers are on CHANGE COLOR REGISTERS. Then press <code>START</code>. Now you're looking at the color palette routine. The color in the large screen area is the color of register 1. All the characters on the map that are this color are entered as register 1 characters. Press <code>SELECT</code> several times; as the text window indicates, this rotates the color registers. Next, we will change one of the colors. Select register B, the background color register. Right now, it's a rust orange. Let's make it white, so the map will look like winter. To change colors, we need to change both hue and intensity.</p>

<h3>Changing Hue</h3>

<p>To change the hue, you use either the joystick or the arrow keys (you need to use CTRL with the arrow key in this instance). Push the joystick left or right, or press the left-arrow or right-arrow key. The color changes in the big window. Keep pushing the joystick or pressing the arrow key until the gray color appears.</p>

<h3>Changing Intensity</h3>

<p>Now, change the intensity, which is the brightness of the color. We are currently looking at white, so a bright white is really white, while a dim white is gray, and a "dark" white is black. To change the intensity, push the joystick forward or back, or use the up-arrow or down-arrow. Get a nice bright white. Once you have it white, press <code>OPTION</code> to return to the MENU and then press <code>START</code> to return to the map. The background is now white, a field of snow. Or did you change the wrong register? Maybe you have snowy mountains instead. Go ahead; experiment with the colors. You're getting used to using <i>Mapmaker</i>.</p>  

<h3>Changing Character Sets</h3>

<p>After you've tried out the color changing routine, go back to the MENU and select the CHANGE FONT option. In <i>Mapmaker</i> you work from a set of 64 characters. However, to make a complex display, we sometimes need more than 64 characeters. The full character set has room for 128 characters. You can swap to the second set of 64 by using the CHANGE FONT option of the MENU. You still can't use more than one of the 64 character subsets on any one line of the display, but skilled programmers can divide the screen and use different map "lattitudes." With CHANGE FONT, you can swap the character base, or load an entirely new font of characters. This can make the map look pretty strange.</P>

<p>Let's try it. Press <code>START</code> with the pointer on the CHANGE FONT option. Then, press the "S" key for "swap". Now, return to EDIT mode. The map is no longer a map, but a field of text characters. Go back to the MENU again. Now, we want to exit from <i>Mapmaker</i> briefly. Set the pointer on the QUIT option. Make it a practice never to leave <i>Mapmaker</i> except through the QUIT option. This time, we don't want to alter the demostration file, and so we just QUIT. Now, press <code>START</code> and read the warning. This protects you from losing a lot of work by accident later on. This time, we press <code>START</code> again, and the program terminates after locking DEMO.MAP on the diskette.</p>

<h3>Creating A New Map</h3>

<p>Let's look at how to initiate a new map. Type RUN and press RETURN. The program returns you to PROGRAM INITIALIZATION. This time, type "C" in response to the Create ... Load prompt. The program requests the dimensions of your new map, width first. Choose any even width between 22 and 128 (<i>Mapmaker</i> automatically rounds an odd number down by 1) and press RETURN. Using an even number is a requiredment of the fine scrolling routine. Now choose the height; the range can be from 13 to 255. However, width times height cannot exceed either 4K (4096) on a 32K system, or 8K (8192) on a 40K system. If you pick a height that is too large, <i>Mapmaker</i> will correct your number to an acceptable one.</p>

<p>After entering height, <i>Mapmaker</i> starts creating your map display by laying out the workspace. It draws a border around your map area, and assigns a set of default colors to the color registers. ("Default" just means that these are the standard colors. Black is the ATARI default background color.) You can check these colors through the color palette routine. After drawing the borderm, you are ready to edit. Go to it. You've already done some editing. An appendix contains a complete listing of the all-purpose (ALLPRPS.SET) character set. Read the sections titled "Character Sets" and "Color Registers" to understand better how to use the characters.</p>

<h3>Saving A Map</h3>

<p>To save your handiwork, go to the MENU and select the SAVE option. This will write your map to the diskette. Next time you run Mapmaker, you can recall your map for futher editing, or for just showing off. It will be named FILE1.MAP on the diskette. The section on the MENU options tells you more about saving maps.</p>

<p>Be sure to read the rest of the manual before getting too far into using Mapmaker. It's full of useful information.</p>

<h2>Using <i>Mapmaker</i></h2>

<h3>Background</h3>

<p>Anyone who has experimented with the extensive graphics capabilities of the ATARI Computer is familiar with its high-resolution, multicolor graphics mode. Using this mode, a programmer can draw quite detailed pictures as long as he or she is willing to plot out the graphics commands neeeded to produce an elaborate display. Various hardware and software aids are available to help non-professional users create impressive hi-res screen displays. No matter what assistance is obtained from these products, however, hi-res displays are significant consumers of computer memory. A single screen of GRAPHICS 7 display requires about 4K of memory. While this is not too taxing for a BASIC program run on a 40K, disk-based system, few programmers are satisfied with a single hi-res picture. The alternatives for adding additional displays are either frequent disk access or significant additional memory commitment.</p>

<p>A much more serious problem arises for programmers wanting to create and use a multiscreen display with viewing of the display through scrolling. At 32 bytes per screen, a modest ten-screen display leaves no room for program logic. Obviously, this situation is unacceptable. Fortunately for ATARI Computer owners, the computer comes to the resuce with two advanced features that in combination make creating a hi-res, ten-screen display possible in just 2.4K of memory. These features are the five-color text modes and the ability of the ATARI Computer to use redefined character sets.</p>

<p>
 
![eastern-front-1941-crimea](https://user-images.githubusercontent.com/3913623/228945344-c3442434-39e9-404a-88c0-d4845ce3f429.png)
<br/>
<strong>Redefined Character Set Map In <i>Eastern Front (1941)</i> by Chris Crawford</strong>

</p>

<p>Most users have seen displays using the larger multicolor text modes. In BASIC, these are the mode GRAPHICS 1 and 2. By using GRAPHICS 2, in particular, a single text character can fill an 8x8 pix area of the screen. By redefining text characters so that they become portions of a picture or map display, a small allotment of screen memory can hold a truly impressive multiscreen display. Anyone who has seen the program <i><a href="http://www.atarimania.com/game-atari-400-800-xl-xe-eastern-front-1941_5986.html">Eastern Front (1941)</a></i> can attest to the remarkable detail obtainable from a small amount of screen display memory. The multiscreen map, plus extensive game logic, of <i>Eastern Front</i> requires only 16K of memory.<p> 

<p>  
 
![image](https://github.com/billlange1968/Mapmaker/assets/3913623/f31de226-2965-4c83-aeb2-081cdfcad9d5)
<br/>
<strong>Redefined Character Set Map In <i>Getaway!</i> by Mark Reid</strong>  

</p>

 
<p><i>Mapmaker</i> lets you make multiscreen displays using redefined GRAPHCIS 2 characters. Without <i>Mapmaker</i>, to create such a display, you'd have to arduously prepare a string of character names which, when displayed through an appropriate display list, would result in the desired map appearing on the screen.</p>
 
<p><i>Mapmaker</i> does not include a character set editor. There are a number of good text character editors on the market, including <i>Instedit</i>, available from APX. (See the section on "Character Sets" for a further discussion of character editors.) <i>Mapmaker</i> is equipped with an all-purpose mapping character set so that users without a character editor can still use the program. This character set is further described in the section titled "Character Sets". The map file included with the program demonstrates what can be done with <i>Mapmaker</i> using the all-purpose character set.</p>
 
<p><i>Mapmaker</i> was originally developed to facilitate the creation of maps to be used in simulations of historical conflicts, in other words, for wargames. Wargames designers using <i>Mapmaker</i> will be encouraged to improve the quality of graphics in professionally designed simulation games. Whether you're a professional simulation game designer, or are simply interested in getting the most personal enjoyment out of your ATARI Computer, you'll find using <i>Mapmaker</i> a pleasurable and rewarding experience.</p>
 
<h3>Program Capabilities</h3>

<p>The standard dimensions of GRAPHICS 2 full screen display (really GRAPHICS 2+16) is 20 characters wid by 12 line high. The smallest display <i>Mapmaker</i> supports is a 22x13 character display. This limitiation is because the program uses a fine scrolling routine that cannot properly manage a single screen display. The limitation shouldn't be considered a liability, however. You'll quickly discover that a small display area gives you insufficient range for an interesting display.</p>

<p>By comparison to the minimum display size, the maximum display supported by <i>Mapmaker</i> is truly awesome. The program makes up to 8K of memory available for screen display. At 240 bytes per screen, 8K provides room for a single display comprising over 34 screens of total display area. Display width can vary from 22 to 128 characters; height can range from 13 to 255 character lines. The only limitations are that the product of width times height cannot exceed 8K (8192 bytes) and the width must be an even number (to simplify the fine scrolling routine).</p>

<p>(If you have a 32K system, your maximum display area is limited to 4K of memory, rather than 8K. The full 8K is available only on systems with 40K or more of memory. However, a 4K area still leaves room for more than 17 screens of display.)</p>

<p>GRAPHICS 2 is a five-color mode. That is, the characters can be any of four colors, and the background can be a fifth color. <i>Mapmaker</i> supplies a set of default colors (which differ from the standard ATARI default colors) and provides an easy-to-use facility for altering the "playfield" color registers to allow for any combination of five colors on the display. These color choices are stored with the diskette MAP file so that they are restored automatically upon recalling the map file.</p>

<p>Your primary method of communicating with <i>Mapmaker</i> is through the keyboard. However, you can also use a joystick to control the display. The joystick provides for faster scrolling and cursor movement, particularly in diagonal motion. Other features include (1) the ability to swap character sets during editing, (2) a facility for accessing character editor programs directly from the <i>Mapmaker</i> program, (3) BREAK key disablement to protect against accidental loss of edit work, and (4) automatic file selection and naming.</p>

<p>Creation of a multiscreen display is an unavoidably time-consuming task. Be prepared to spend several sessions creating a single display, and be prepared for certain amount of tedious repetition entering characters for portions of displays, such as bodies of water. Clever choice of character shapes, as well as careful selection of field versus ground, will ease your task considerably.</p>

<p>If you're not very familiar with the concept of a hi-res display created from redefined character sets, read the section "Understanding Redefined Text Displays" before using <i>Mapmaker</i>.</p>
 
<h2>EDIT Mode</h2>

<h3>General Information</h3>

<p>You use EDIT mode to edit your displays. While in EDIT mode, you can move the display window and the cursor using either the joystick or the arrow keys on the keyboard. You can alter the character under the cursor through the keyboard. The <code>OPTION</code>, <code>SELECT</code>, and <code>START</code> keys all have important functions in EDIT mode.</p>

<h3>Scrolling</h3>

<p><i>Mapmaker</i>'s ability to create multiscreen displays is useless unless you can view different portions of the display with ease. This is accomplished with a fine scrolling routine, which moves the screen across the display like a window. The routine is described in detail in the section titled "Fine Scrolling". To scroll the display, hold down the SHIFT key and press any of the four arrow keys. The window moves in the direction of the arrow pressed. For example, to see portions of the display below the bottom of the screen, use the down arrow.</p>

<p>You can also scroll the display using a joystick. Press and hold the red trigger button on the joystick while pushing the joystick in the direction of desired window movement. You can scroll diagonally with a joystick, whereas you can’t with the keyboard arrows. The display will not scroll past the borders which define the length and width of the display.</p>

<h3>The Cursor</h3>

<p>When <i>Mapmaker</i> first goes into EDIT mode, the screen shows the upper left portion of the display. In the top left corner of the display, on the border, is a blinking cursor. The cursor keeps track of the current location of the character editor. In the lower right of the screen, the current coordinates of the cursor display. Starting from position 0,0 in the upper left, the X axis extends to the right along the width of the display. The Y axis runs down the screen matching the height of the display. As you move the cursor, the program constantly updates the coordinate information. The other information in the lower right concerns the status of the INVERSE flag. When this is OFF, character entry is in the colors of color registers 1 and 2. When the flag is ON, characters appear in the colors of registers 3 and 4. The flag flips each time you press the ATARI (INVERSE video) key prior to entering a new character onto the display. For more discussion of the INVERSE flag, see the section titled "Color Registers".</p>

<p>You can move the cursor in several ways. You can move it by pressing an arrow key. Hold down an arrow key for repeated cursor movement. Or, you can move the cursor by pushing the joystick in the direction in which you want cursor movement. As with scrolling, you can move diagonally only through the joystick. The cursor also moves automatically under program control during scrolling. As the window is moved, the cursor remains in place. However, as the cursor disappears off the edge of the screen, it moves under program control so that it lurks about the edge of the display. This is indicated by the coordinates being updated during fine scrolling. When you finish scrolling, if the cursor isn't visible, a few cursor moves will bring it into view. Also, if you move the cursor off the screen, the cursor will move back to the screen as soon as you stop issuing cursor directions.</p>

<p>The cursor indicates the current location for character insertion onto the display. This is further discussed in the following section, "Character Editing."</p>

<p>You can turn off the cursor to view the display without the distraction of a blinking cursor. Press the SELECT key to remove the cursor and the information display in the lower right of the screen. Press SELECT again to redisplay the cursor. The SELECT key also alters the "colors" of the coordinate data. Orginally displayed in black, the readout will display in white when the cursor is turned off and then turned on again. This is useful when you alter the background color from the default choice of white to a dark intensity color. Press SELECT twice more to redisplay the readout in black.</p>

<h3>Character Editing</h3>

<p>You use the keyboard and the <code>START</code> key to enter and change characters on the display. Position the cursor at the location desired for a new character. Next, press the <code>START</code> key; the cursor stops blinking. Now press the key corresponding to the character desired. That character appears on the screen at the cursor location, and the cursor blinks again. The <code>START</code> key in EDIT mode signals to Mapmaker that the next key pressed should be translated into a character to be displayed at the current cursor location. You may press the ATARI key to change color registers after pressing the <code>START</code> key but before you press the key for the character. All keys are interpreted as characters, even RETURN, TAB, and SHIFT-CLEAR. The BREAK key is disabled. Any key you press is converted into characters. Therefore, you can't lose the display no matter what key you press (see the warning about the SYSTEM RESET key below, however). The keyboard is in lower case, so use the SHIFT key to enter uppercase characters. You can still use the CAPS-LOWR key to lock in upper case or the CONTROL (CTRL) key when you need to enter a series of such characters.</p>

<p>The SYSTEM RESET key has not been disabled or reprogrammed. Never press this button while using <i>Mapmaker</i>, unless you’re certain you don’t wish to save your map work. To exit the program, use the MENU.</p>

<h3>Exiting EDIT Mode</h3>

<p>Use the <code>OPTION</code> key to leave EDIT mode and return to the MENU, where you can access <i>Mapmaker</i>'s special functions. You can also return to EDIT mode from the MENU. The next section describes the MENU functions.</p>

<h2><i>Mapmaker</i> Menu</h2>

<h3>General Information</h3>

<p>In addition to the ability to save and recall edited map files, <i>Mapmaker</i> contains several special functions, which you can access through the MENU. The options are described below.</p>

<code>EDIT MAP</code>

<p>Use this option to exit from the MENU and enter EDIT mode. The screen returns to the map display at the same location that was on the screen when you pressed the <code>OPTION</code> key.</p>

<code>CHANGE FONT</code>

<p>Use this option to load a different character set file. Or, you can swap the character base from the uppercase/punctuation set to the lowercase/control character set, and back. The alternatives are displayed when you press <code>START</code> while the pointers are set on this option. The choices are to press "S" to swap the character base, or "L" to load a new font. Be sure that the diskette containing the font to be loaded is already in the drive before choosing the "L" option. If there are several character sets on the diskette, the program gives you a choice of files to load. After loading or swapping a character set, you return to the MENU.</p>

<code>RUN FONT EDITOR</code>

<p>This selection isn’t active in this version of <i>Mapmaker</i>. Choosing this selection has no effect other than to reset the MENU pointer at EDIT MAP. It’s included because the option to move back and forth quickly and easily between <i>Mapmaker</i> and a character editor program is often desirable when you're designing the characters as they’re needed, rather than all at once before map editing commences. The option is inactive, in part, because its exact form depends on the character editor program in use, and in part because alterations are usually required in the editor program to optimize the rotation between it and <i>Mapmaker</i>. See the section titled "Character Sets" for further information.</p>

<code>CHANGE COLOR REGISTERS</code>

<p>Use this option to activate a mechanism for altering the colors in the five “playfieid" color registers. The screen shows a split-screen display. The color of register 1 fills the upper area. In the lower text window are instructions for altering the registers.</p>

<p>You can vary both the hue and the intensity of colors, using either the keyboard or joystick. To change the hue, move the joystick right or left, or hold down the CTRL key and press the left-arrow or right-arrow. As the text window indicates, the first register displayed is register 1. To select registers 2 - 4 or the background "B" register, press the SELECT key. The color of each register displays in turn. The colors selected apply only to the map display, but the changes are permanent, and are stored with the map file on diskette. You can alter them again by returning to this option. Press the OPTION key to return to the MENU. Instructions for using the color changing facility display in the text window.</p>

<code>SAVE MAP TO DISK</code>

<p>Use this option to save your entire map on the diskette currently in drive 1. Use SAVE often; it protects your work. The file will contain the values of the five color registers for the map at the time you select this option. <i>Mapmaker</i> includes an automatic file naming facility. If you’re creating a new map display, <i>Mapmaker</i> assigns the name FILE1.MAP to your map the first time you save it. If a file already exists on the diskette named FILE1.MAP, <i>Mapmaker</i> overwrites it, unless it is currently locked. If <i>Mapmaker</i> encounters such a locked file, the program names the new map file FILE2.MAP. Subsequent files are named FILE3.MAP, and so on.</p>

<p>At PROGRAM INITIALIZATION time, if you’re loading an existing MAP file, that file is unlocked, and <i>Mapmaker</i> uses that filename when you select the SAVE option. You may freely change filenames through the DOS menu. The only requirement is that the extender of the filename must be ".MAP" (for example, "USA.MAP"). The automatic filenaming facility is efficient and safe, but it requires you always to exit <i>Mapmaker</i> by way of the QUIT option. <strong>Never leave <i>Mapmaker</i> by pressing the SYSTEM RESET key.</strong> Once the MAP file has been saved, control returns to the MENU. You can return to EDIT mode or terminate the session using the QUIT option. See the section on MAP FILES for further information regarding the contents of saved files.</p>

<code>QUIT</code>

<p>Use this option to leave <i>Mapmaker</i>. Using QUIT right after using the SAVE option locks your MAP file before you exit the program. Otherwise, when you select QUIT, the program displays a warning that no SAVE has occurred since the last time you were in EDIT mode. If you forgot to save your display, press <code>OPTION</code> to return to the MENU. Otherwise, pressing <code>START</code> again locks any currently open MAP file and returns you to BASIC.</p>

<h2>Technical Information</h2>

<h3>Understanding Redefined Text Displays</h3>

<p>To understand the technique involved in creating a text-based, high-resolution display, you first need to understand the difference between a text mode and a bit-map mode. The computer generated display on the television screen is composed of many small dots, called "pixels" (for "picture element"). A given pixel appears as a dot of color on the screen, or as a gray or white dot. Screen displays are made up of patterns of these dots. A bit-map display uses computer memory to store the status of individual pixels using one or two bits of memory. Two-color, bit-map graphics modes use one bit per pixel ("on" or "off"), whereas four-color modes use two bits per pixel (to choose one of four colors). Although these modes let a single byte of memory store the color data for four or eight individual pixels, higher resolution displays can have thousands of pixels on the screen.</p>

<p>Text modes, on the other hand, use relatively little screen memory, because each byte now names a text character. Individual text characters on the screen comprise an area of 64 pixels (an 8x8 area); hence much less memory is needed to fill the screen. When operating in a text mode, the screen display system reads each byte of screen memory and uses the value found to locate an eight-byte shape in a table of character shapes. The 64 bits of this byte group describe the appearance of the text character on the screen. For example, Figure 1 shows the shape of the letter "R" in standard ATARI text format.</p>

<p>
<img width="98" alt="atascii-R" src="https://user-images.githubusercontent.com/3913623/229177667-1dc0b740-65a3-437f-86af-6b5c370fd573.png"><br/>
<strong>Figure 1: "R" in standard ATARI text format</strong>
</p>

<p>The standard text character shape table is stored in a 1K area of the 10K ROM Operating System. One byte in RAM, address 756 ($2F4 hex), and referred to as CHBAS, is a "pointer" to the table of text shapes. This means that location 756 contains the high byte of the two-byte address where the shape table begins. The shape table starts at location 57344 ($E000) and so the value stored in location 756 is 224 ($E0), which is 57344 divided by 256. If you were to change the address stored in CHBAS, you would be telling the computer to look elsewhere to find the shape table. This lets you create a table of alternate character shapes, store that table in a 1K area of RAM, and tell the ATARI to use that set of shapes for displaying text on the screen.</p>

<p>Suppose you've redefined the shape of the letter "R" to look like the shape in Figure 2.</p>

<strong>Figure 2: Redefined "R"</strong>

<p>Now when you call for the letter "R" on the screen, you see in its place a tree. To create a forest on the screen, you would enter several R's in close contact. As characters are put on the screen, they stand shoulder to shoulder without visible gaps or seams. Standard characters maintain separation by not filling the entire 8x8 area they are allocated. In redefining text shapes, you can run right up to the borders of the character grid. Rivers and coastline are generated by making characters which meet at common locations on the edges of the character grid. Figure 3 shows two shapes of "North Coast" characters which, when placed side by side, display an irregular pattern of seacoast.</p>

<strong>Figure 3: North Coast Characters</strong>

<p>To accomplish the <i>Mapmaker</i> technique, you create a variant character set with symbolic and cartographic shapes, then load that shape table into RAM, point to it, and start plugging in characters in a multiscreen GRAPHICS 2 + 16 (i.e., full-screen) display. <i>Mapmaker</i> provides an all-purpose mapping character set (the file is named ALLPRPS.SET) for you to experiment with. However, the full power of <i>Mapmaker</i> comes into play when you use a character editor program to create your own redefined character set.</p>

<p><i>Mapmaker</i> uses GRAPHICS 2 for two reasons. First, GRAPHICS 1 and 2 are five-color modes, compared to GRAPHICS 0, which is only a 1 1 /2-color mode. Second, Mapmaker uses GRAPHICS 2 rather than 1 because GRAPHICS 2 characters appear square on the screen whereas GRAPHICS 1 characters appear rectangular. The GRAPHICS 2 characters fill a larger area of screen per character, and thus use the least amount of memory per screen display.</p>

<p>In GRAPHICS 2, only 64 of the 128 character shapes are available for use because two bits of the byte that stores the character "name" value are used to denote the color the character should be displayed in. The remaining six bits provide for a range of values from 0 to 63. Thus, a given map in <i>Mapmaker</i> is limited to 64 different shapes. Usually, this is more than enough.</p>

<p>For more information about redefined character sets, see the BIBLIOGRAPHY. A thorough understanding of this facet of the ATARI Computer's design is critical to optimal use of <i>Mapmaker</i>.</p>

<h3>Character Sets</h3>

<p>The magic ingredient in <i>Mapmaker</i> displays is the redefined character set. The section titled “Understanding Redefined Text Displays" briefly explains the technique. You can obtain more information from some of the literature mentioned in the BIBLIOGRAPHY. This section addresses facets of redefined character sets of particular importance in using <i>Mapmaker</i>.</p>
 
<p>You can't create new character sets with <i>Mapmaker</i>. For that you need a character set editor. <i>Instedit</i>, the character set editor available through APX, creates files with a filename extender of "SET" that <i>Mapmaker</i> accepts as character sets. Another good editor is <i><a href="http://www.atarimania.com/utility-atari-400-800-xl-xe-iridis-2_29794.html">Fontedit</a></i>, which is part of <i><a href="http://www.atarimania.com/utility-atari-400-800-xl-xe-iridis-2_29794.html">IRIDIS #2</a></i>, published by The Code Works. <i>Mapmaker</i> accepts files created by <i>Fontedit</i>. These use "FNT" as a filename extender. You may prefer yet another character editor. To be usable by <i>Mapmaker</i>, a character set file must have the following characteristics:</p>

<p>1. The filename must have the extender "SET" or "FNT".</p>
<p>2. The file must be a 1K binary format file of character shapes in the same order as they appear in the ROM OS.</p>

<p>When using a character set in large text graphics modes, only 64 characters of the 128 character set are available since the one-byte character "name" must include the color register value for displaying that character. Two bits identify the color; the other six bits name the character. <i>Mapmaker</i> initializes with the uppercase/punctuation subset of the character set. When redefining a set, use this subset rather than the lowercase/control character subset. You may use the latter, provided you also use the CHANGE FONT option in the MENU to swap the character base.</p>

<p>A blank font table is provided in the back of this manual to help you in creating new fonts. As you create characters, enter their descriptions into the appropriate areas of the table. You may make photocopies of this table for your personal use only.</p>

<p>The table also indicates the keys corresponding to the uppercase/punctuation set for generating characters in registers 2 and 4. For example, "A" generates a character in color 1, while "a" displays the same character in color 2. Of course, the same correspodence applies for registers 3 and 4. The difference is that the INVERSE flag must be ON to obtain registers 3 and 4. The status of the INVERSE flag is provided along with the cursor coordinate readout.</p>

<p>When creating a new character set, a few guidelines should be followed. Virtually every character set needs a "fill" character and a "null" character. <i>Mapmaker</i> expects the first character in the set to be the "null" character, obtained by pressing the space bar. This is ASCII value 32 ($20) and internal value 0. This is the same as the standard character set. If you use the lowercase subset, you must redefine the CONTROL-COMMA character to be blank. <i>Mapmaker</i> also expects to find a "fill" character at ASCII 42 ($2A). This is value 10 ($0A) in internal code and it corresponds to the asterisk ( * ) character. The standard character set lacks a "fill" character, that is, a character with all 64 pixels "on". This corresponds to the inverse of a blank. The "*" was chosen because it's close to both the <code>START</code> key and the arrow keys. You'll find many occasions to enter multiple fill characters. Since the map border consists of register 4 fill characters, the automatic border drawing routine creates a useless edging if the "*" character isn't properly defined to be "fill." The other 62 characters can be any shapes you desire.</p>

<p>A disciplined approach to creating a new map begins with a plan for the colors and shapes you'll need to interpret the image you wish to display. Keep in mind that 64 shapes are not really all that many. Avoid too many unique shapes and get as much use out of all 64 as possible. If you're using <i>Instedit</i>, you'll see the standard character set displayed in a table. Your first step will be to change the character to a fill character, all pixels on. Then start constructing your other shapes by selecting each character in turn, reconfiguring it to suit your needs. Remember that you must use either the uppercase/punctuation half of the set or the lowercase/control character portion. With <i>Instedit</i> you can try out different character combinations as you create them. You can always go back and revise individual characters if they don't look quite right in your map, but you'll save some time by trying them out as you create them.</p>

<p>After each character is edited, enter a description of the new character in the Character Set Table next to its corresponding key character. You can make photocopies of the table in the back of this manual to help you keep track of your character sets.</p>

<p>The SAVE command in <i>INSTEDIT</i> is the proper method for storing your character set on diskette for <i>Mapmaker’s</i> benefit. You can put several .SET files on a single diskette; <i>Mapmaker</i> will give you a choice of files to load if it encounters more than one.</p>

<p>The file ALLPRPS.SET is designed to be an all-purpose mapping font. It contains many standard mapping characters, and provides good examples of how irregular terrain can be created through artful character design. Note, for example, that all river characters terminate at the same point on corresponding sides of each character. Coastline can be varied by one pixel for its endpoints as this fits with the irregularity of the coast in any event. At least two characters of each type of terrain should be made to provide for variety and to enhance irregularity. For extended coastlines, four different characters provide a more authentic look.</p>

<p>In sum, a map is only as good as its character set. The more creative your character set, the more original and appealing will be your map. <i>Mapmaker</i> encourages experimentation because it’s so easy to use.</p>

<h3>Option 3: <code>RUN FONT EDITOR</code></h3>

<p>In the description of the MENU, the third option, RUN FONT EDITOR, is inactive. Inquisitive users will discover that lines 7190 and 7195 of MAPMAKER.BAS contain REM lines with code for activating this MENU item. You can implement them by removing the REM's and inserting the name of your character editor program in line 7195. If it were this easy, however, the choice would have been made active. In reality, the task is more difficult. Some modification will probably be necessary to your character set editor program before this transition works smoothly. The goal is to have the editor program come up with the current redefined font already accessible for further editing. The editor program should also provide a quick return to <i>Mapmaker</i>. The solution isn’t in this manual. You’ll need to devise the proper code for linking the two programs.</p>

<h3>Color Registers</h3>

<p>Careful selection of color mixtures is critical to an attractive display. <i>Mapmaker</i> uses BASIC's GRAPHICS 2 mode to display characters. This is a five-color text mode, meaning that each character can be displayed in one of four colors against a background that can be a fifth color. A single character can't contain more than one color. There are other graphics modes in the ATARI Computer that do allow for multicolor text characters. <i>Mapmaker</i> doesn’t currently support these other modes, however. This means that any one square of map area should not contain more than one map feature. If you want a river to wind through a forest, put tree characters next to the river charcters. The only way to put tree and river in the same character is to have them both the same color. If you like green rivers or blue trees, go ahead. Another problem with mixing features in a single character is that the character becomes too specialized. With only 64 characters in your palette, you have to get a lot of use out of almost all of them. Creating too many unique characters limits your display.</p>

<p>Recall that the character "name" selects both character and color. This feature deserves more explanation. Each character on the screen corresponds to one byte in RAM. The position of those bytes determines the position of the characters in the display. In reality, the display is one-dimensional in RAM. If the display is, for example, 80 characters wide, then the first 80 bytes of display RAM hold the top row of the display, the next 80 bytes hold the next row, and so on. In each byte is a value corresponding to the character to be displayed. Suppose a particular byte is to display the "fill" character in the color of register 4. This is, in fact, what the display border is composed of. The byte will then hold this binary value: 11001010. The two high bits, 11, designate the color. This is read as a binary value of 3 in decimal. A two-bit value can range from 0 to 3. For ease and clarity, we number the color registers 1 to 4, but internally they are numbered 0 to 3. Hence, 11 binary refers to color register 4, i.e., the fourth of four. The other six bits "001010" are read as value 10 decimal, the internal code value for the character, which we redefined as the "fill" character. Since six bits can range from 0 to 63, we can name 64 characters in this graphics mode. So we see that the binary value "11001010" or 202 decimal ($CA) "names" the "fill" character in color 4.</p>

<p>Color mixing is a process of trial and error. The ATARI Computer has a lot of colors to choose from, in part so that you can obtain pleasing color combinations. Intensity of the different color registers plays a key role in color mixing. Too many dark colors make a dim, muddy display that doesn’t show good contrast. Too many bright colors can be unpleasantly dazzling. The default colors were chosen to provide some basic shades that work acceptably well together. Your displays don't have to keep to these color choices.</p>
 
<p>One guideline for selecting colors that makes mapping easier and lets <i>Mapmaker</i> work better for you is as follows. Registers 1 and 3 should be of contrasting intensity, and the same for registers 2 and 4. You'll want to maintain some contrast anyway, and this scheme works better in <i>Mapmaker</i> because the cursor blinks by shifting colors between registers 1-3 and 2-4. If these colors are too similar, the cursor won't have enough contrast to provide a noticeable blink. If you have changed colors and find the cursor hard to spot, readjust the colors for more contrast. You can always change the colors again when you’ve completed the map.</p>

<p>One final note that applies to both characters and colors: as you create a map with <i>Mapmaker</i>, you are constructing a "field/ground" display. By this is meant that you're designating a background color and then overlaying shapes on the background in other colors. It's more usual to see the shapes as "field", that is, covering the background with their shape content. It's entirely possible, however, to create shapes from the "ground", that is, to outline the shapes, fill all the character area around the shape, and let the background color show through as the representation of the shape. While the more customary approach is recommended, certain maps may call for a field/ground reversal that could result in a stunning display. The point is not to let your imagination be bounded by what you’ve seen. There are many paths to orginality.</p>

<h3>Map Files</h3>

<p>If you ever plan to do anything with the maps you create other than to revel in how clever they are, you must understand the structure of the files in which they are saved on diskette. The map data files must have the extender "MAP" in the filename. <i>Mapmaker</i> recognizes no other data file. The program also contains an automatic file naming system described earlier in this manual.</p>

<p>When <i>Mapmaker</i> saves a display, it writes a diskette file, which contains three sub-elements. The first two bytes of the file are the width and height of the display in numbers of characters. These values are always less than 256 and thus are one byte in size. When a file is read in, these two values are used to determine the amount of display RAM required for the display. This is particularly critical considering that a display block cannot cross a 4K boundary in RAM, while <i>Mapmaker</i> displays can range up to 8K.</p>

<p>The next five bytes on the file are the values of the five color registers, first the four text registers and then the background color. This enables <i>Mapmaker</i> to restore the color choices made during earlier editing sessions. The third and largest subsection of the file is the map data. This is written by the simple yet effective method of defining the entire display area in RAM as the buffer for a CIO call for disk output. I am indebted to the publication <i><a href="https://archive.org/details/ataribooks-de-re-atari/mode/1up">De Re ATARI</a></i> for describing the function and use of the IOCB in relation to the multiple GET CHARACTERS function. This little subroutine string (CIOS) in <i>Mapmaker</i> does yeoman service in quickly reading in font and map files and in writing out display data. Five simple POKES and a USR call, and you can read or write any data file. Lines 8000-8080 in <i>Mapmaker</i> write the MAP file. If you can understand this, you can construct the necessary code to read the map into another program application. Making maps is fun, but using them in other programs is rewarding. Read <i>De Re ATARI</i> and examine <i>Mapmaker</i>, then write your own program around a map display of your own creation. That is what <i>Mapmaker</i> was really created for.</p>

<h3>Fine Scrolling</h3>

<p>Face it, you really have to know something about assembly language to implement fine scrolling. This technique requires not only a wholesale modification (actually a complete rewrite) of the display list, but also the ability to update the entire display list during the course of a single vertical blank. Furthermore, my experiments with the fine scrolling registers suggest that trying to manipulate them with POKEs simply results in a jumpy, unstable screen display. In short, if you don’t know a lot about display lists, USR routines and vertical blank interrupts, get someone to teach you before you try to implement fine scrolling.</p>

<p>Assuming you are at ease with these subjects, the assembly listing of SCROLL.OBJ is provided for your information. It is read into the unused area of the player-missile graphics region, which physically resides just below the display area in <i>Mapmaker</i>. (You didn’t realize <i>Mapmaker</i> has PM graphics? What do you think the cursor coordinate readout is?) Once read in, it is activated by a short USR routine in line 11601 that resets the immediate vertical blank vector to the address of SCROLL. Henceforth, each time the screen is drawn, this routine is executed. It looks to see if the proper keyboard or joystick conditions exist to command scrolling, and if these are tripped, it executes the proper steps to accomplish the scrolling function.</p>

<p>The assembly listing is pretty well documented. If you intend to use a map of your creation in another program, you’ll have to use a routine similar to SCROLL to enable you to see the whole display. Note that SCROLL uses some page zero of RAM and also stores some values in page six. SCROLL used to live in page six. That was when it was only joystick-driven. When I added keyboard drive, it outgrew one page of RAM. I moved it, but the data addresses stuck. There is so much going on in <i>Mapmaker</i> anyway, what with vertical blank interrupts and multiple display lists, that I thought it best to ban any other routines from page six while <i>Mapmaker</i> was running. Note, by the way, that <i>Mapmaker</i> supports three separate display lists simultaneously.</p>

<p><i>De Re ATARI</i> has something to say about fine scrolling, but you have to see it in action to really learn how to use it. SCROLL is in this manual because you have to understand the technique before you can apply your maps to other applications. I hope it becomes a little clearer to those of you who choose to delve more deeply into your computer’s capabilities.</p>

<h2>Appendix A: <i>Mapmaker</i> ATARI BASIC Source Code</h2>

<p>

![mapmaker bas](https://user-images.githubusercontent.com/3913623/229140353-dfc9eb3d-5e41-47c7-9344-e2f099f2894d.png)

</p>


<p>  

<h2>Appendix B: Included Character Sets</h2>  
<p>The Mapmaker disk contains the following character set files: ALLPRPS.SET, WIZARD.FNT, NORTH5.FNT, MIDDL5.FNT, SOUTH5.FNT, and WFTFNT.FNT.</p>
<h3>ALLPRPS.SET</h3>
<p>

 ![image](https://github.com/billlange1968/Mapmaker/assets/3913623/fda0343b-0a39-4b20-bbb3-c13a0f57cb4b)  
 <strong>ALLPRPS.SET Characters 0-118 In Graphics Mode 1+16</strong> 
</p>
<pre>
1000 DATA 0,0,0,0,0,0,0,0,16,112,64,220,116,12,24,48,16,24,8,24,48,32,48,24  
1010 DATA 16,24,28,204,108,56,0,0,16,48,56,235,110,6,0,0,0,0,16,216,120,24,12,24  
1020 DATA 16,24,14,31,25,12,12,24,0,0,224,179,58,14,4,0,0,0,195,199,110,56,24,16  
1030 DATA 16,24,8,249,99,62,0,0,255,255,255,255,255,255,255,255,240,228,253,255,255,246,243,248  
1040 DATA 1,3,63,254,228,128,0,0,176,224,192,0,0,0,0,0,0,0,5,5,37,47,127,127  
1050 DATA 0,24,90,102,90,102,90,102,0,10,15,11,14,11,30,30,0,168,248,232,120,216,124,124  
1060 DATA 0,54,42,54,32,32,32,32,0,0,92,80,124,20,116,0,0,40,40,238,0,238,40,40  
1070 DATA 0,16,16,170,84,40,68,0,255,255,251,253,238,224,224,240,251,241,229,192,0,170,0,0  
1080 DATA 255,239,221,59,7,160,9,3,32,112,248,32,8,28,62,8,4,14,31,4,16,56,124,16  
1090 DATA 0,0,16,56,124,254,16,0,0,32,112,248,0,8,28,62,8,28,62,0,32,112,248,0  
1100 DATA 0,0,16,56,124,254,0,0,128,96,16,8,28,62,127,0,0,20,54,128,152,27,64,12  
1110 DATA 255,243,193,128,0,0,0,0,255,223,143,31,6,4,0,0,255,255,255,254,190,28,8,0  
1120 DATA 15,31,15,7,0,0,0,0,255,255,255,255,159,15,7,15,15,7,15,31,23,7,3,15  
1130 DATA 63,127,63,31,15,31,7,15,7,7,15,223,127,79,7,15,0,0,0,0,1,3,9,15  
1140 DATA 15,31,127,63,127,255,255,255,24,12,6,14,159,255,255,255,0,0,0,144,246,255,255,255  
1150 DATA 0,0,0,64,226,199,239,255,0,0,0,0,96,240,248,240,240,224,240,249,255,255,255,255  
1160 DATA 240,248,252,248,252,254,252,248,240,224,192,224,240,248,240,224,224,240,248,241,251,255,252,248  
1170 DATA 240,224,128,192,128,0,0,0,255,255,255,255,254,252,246,240,253,240,240,29,64,138,192,224  
1180 DATA 255,111,71,236,1,171,7,31,0,0,0,3,42,95,47,21,0,64,252,224,170,253,250,84  
1190 DATA 0,8,27,154,126,61,100,82,64,40,24,62,28,28,20,20,0,0,0,66,102,60,24,0  
1200 DATA 0,17,10,4,0,136,80,32,68,40,16,0,17,10,4,0,16,24,124,255,254,58,120,16  
1210 DATA 0,0,102,60,231,60,102,0,0,0,0,0,0,0,0,0,24,24,24,31,31,24,24,24  
1220 DATA 3,3,3,3,3,3,3,3,24,24,24,248,248,0,0,0,24,24,24,248,248,24,24,24  
1230 DATA 0,0,0,248,248,24,24,24,3,7,14,28,56,112,224,192,192,224,112,56,28,14,7,3  
1240 DATA 1,3,7,15,31,63,127,255,0,0,0,0,15,15,15,15,128,192,224,240,248,252,254,255  
1250 DATA 15,15,15,15,0,0,0,0,240,240,240,240,0,0,0,0,255,255,0,0,0,0,0,0  
1260 DATA 0,0,0,0,0,0,255,255,0,0,0,0,240,240,240,240,0,28,28,119,119,8,28,0  
1270 DATA 0,0,0,31,31,24,24,24,0,0,0,255,255,0,0,0,24,24,24,255,255,24,24,24  
1280 DATA 0,0,60,126,126,126,60,0,0,0,0,0,255,255,255,255,192,192,192,192,192,192,192,192  
1290 DATA 0,0,0,255,255,24,24,24,24,24,24,255,255,0,0,0,240,240,240,240,240,240,240,240  
1300 DATA 24,24,24,31,31,0,0,0,120,96,120,96,126,24,30,0,0,24,60,126,24,24,24,0  
1310 DATA 0,24,24,24,126,60,24,0,0,24,48,126,48,24,0,0,0,24,12,126,12,24,0,0  
1320 DATA 0,24,60,126,126,60,24,0,0,0,60,6,62,102,62,0,0,96,96,124,102,102,124,0  
1330 DATA 0,0,60,96,96,96,60,0,0,6,6,62,102,102,62,0,0,0,60,102,126,96,60,0  
1340 DATA 0,14,24,62,24,24,24,0,0,0,62,102,102,62,6,124,0,96,96,124,102,102,102,0  
1350 DATA 0,24,0,56,24,24,60,0,0,6,0,6,6,6,6,60,0,96,96,108,120,108,102,0  
1360 DATA 0,56,24,24,24,24,60,0,0,0,102,127,127,107,99,0,0,0,124,102,102,102,102,0  
1370 DATA 0,0,60,102,102,102,60,0,0,0,124,102,102,124,96,96,0,0,62,102,102,62,6,6  
1380 DATA 0,0,124,102,96,96,96,0,0,0,62,96,60,6,124,0,0,24,126,24,24,24,14,0  
1390 DATA 0,0,102,102,102,102,62,0,0,0,102,102,102,60,24,0,0,0,99,107,127,62,54,0  
1400 DATA 0,0,102,60,24,60,102,0,0,0,102,102,102,62,12,120,0,0,126,12,24,48,126,0  
1410 DATA 0,24,60,126,126,24,60,0,24,24,24,24,24,24,24,24,0,126,120,124,110,102,6,0  
1420 DATA 8,24,56,120,56,24,8,0,16,24,28,30,30,28,24,16  
</pre>

<h3>WIZARD.FNT</h3>
<p>

![image](https://github.com/billlange1968/Mapmaker/assets/3913623/0c047fed-bed9-4db8-92e7-154e09189d55)  
 <strong>WIZARD.FNT Characters 0-118 In Graphics Mode 1+16</strong> 
</p>
<pre>
1000 DATA 0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,85,127,93,127,127,99,99,99
1010 DATA 83,219,3,235,8,224,14,238,192,224,112,58,28,14,22,0,32,112,248,0,8,28,62,0
1020 DATA 8,28,62,0,32,112,248,0,0,16,56,124,254,0,0,0,24,24,0,24,24,0,0,0
1030 DATA 216,216,0,216,216,0,0,0,219,219,0,219,219,0,0,0,219,219,0,219,219,0,219,219
1040 DATA 32,112,248,32,8,28,62,8,8,28,62,8,32,112,248,32,4,14,31,4,16,56,124,16
1050 DATA 16,16,8,5,6,0,0,0,8,8,16,32,16,12,4,8,16,24,4,4,8,24,16,16
1060 DATA 16,24,8,4,4,8,16,16,8,24,16,16,48,32,32,16,16,24,8,4,4,4,4,8
1070 DATA 8,8,4,4,24,16,24,8,16,32,32,32,64,96,48,16,0,0,12,19,144,96,0,0
1080 DATA 0,0,0,192,35,28,0,0,0,0,0,56,229,2,0,0,0,0,48,200,7,0,0,0
1090 DATA 0,0,0,56,229,2,0,0,0,0,0,192,32,16,16,16,0,0,224,48,24,4,4,8
1100 DATA 32,32,48,27,14,16,16,16,8,8,104,176,27,4,0,0,255,255,255,255,183,39,3,15
1110 DATA 31,15,15,7,3,0,0,0,7,3,15,7,7,3,15,31,7,31,15,31,31,63,15,7
1120 DATA 15,31,15,63,255,255,255,255,7,15,15,47,127,255,255,255,15,15,39,63,63,255,255,255
1130 DATA 7,31,15,31,191,255,255,255,240,252,254,255,255,255,255,255,224,240,250,254,255,255,255,255
1140 DATA 0,0,2,6,23,31,15,15,0,0,16,28,15,15,15,7,0,0,0,4,15,63,31,7
1150 DATA 0,0,0,9,15,15,31,7,0,0,0,9,207,239,255,255,248,240,192,192,248,240,224,240
1160 DATA 240,248,252,240,248,240,252,240,255,255,255,252,248,240,252,240,255,255,255,236,224,224,240,240
1170 DATA 255,255,251,249,192,224,240,224,0,0,0,144,248,248,240,224,0,0,60,248,240,224,224,240
1180 DATA 240,224,248,248,240,96,0,0,224,224,248,120,112,0,0,0,224,240,248,240,128,0,0,0
1190 DATA 255,255,251,241,129,0,0,0,255,255,203,129,0,0,0,0,255,255,253,185,32,0,0,0
1200 DATA 255,255,247,241,99,32,0,0,255,255,255,255,125,56,0,0,255,255,255,62,28,20,0,0
1210 DATA 255,255,255,191,63,23,7,7,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0,0
1220 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1230 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1240 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1250 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1260 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1270 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1280 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1290 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1300 DATA 1,51,57,61,58,60,62,59,57,62,58,63,1,1,1,1,1,1,1,1,1,1,1,1
1310 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1320 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,47,64,64,64,64,64,64
1330 DATA 64,64,64,34,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1340 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1350 DATA 1,1,1,1,1,1,1,1,1,48,1,1,1,1,1,1,1,1,44,37,1,1,1,1
1360 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1370 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1380 DATA 51,55,1,1,1,1,1,1,1,45,38,1,1,1,1,1,1,1,1,1,1,1,1,1
1390 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1400 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,50,60,54,1,1,1,1,1,1,1
1410 DATA 42,39,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
1420 DATA 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1
</pre>

<h3>NORTH5.FNT</h3>
<p>

![image](https://github.com/billlange1968/Mapmaker/assets/3913623/cbddb176-931c-4144-8169-e599b65be498)  
 <strong>NORTH5.FNT Characters 0-118 In Graphics Mode 1+16</strong> 
</p>
<pre>
1000 DATA 0,0,0,0,0,0,0,0,60,102,219,195,255,90,36,24,255,129,129,231,231,102,60,24
1010 DATA 255,189,153,195,219,126,60,24,255,189,153,219,195,102,60,24,255,231,231,153,153,102,36,24
1020 DATA 15,31,63,31,14,0,0,0,240,224,192,192,96,0,0,0,0,0,0,0,7,15,31,15
1030 DATA 0,0,0,64,224,192,192,240,255,255,255,255,255,255,255,255,3,3,3,1,1,3,3,3
1040 DATA 0,0,0,0,0,187,187,255,192,192,192,128,128,192,192,192,219,255,255,0,0,0,0,0
1050 DATA 24,24,12,6,12,12,12,24,255,129,255,129,255,129,255,0,0,0,0,16,56,0,0,0
1060 DATA 0,32,112,0,8,28,0,0,0,8,28,0,32,112,4,14,0,32,112,4,14,32,114,7
1070 DATA 200,252,255,255,255,255,248,224,68,238,0,68,238,0,34,119,0,0,231,255,255,253,0,0
1080 DATA 0,110,255,255,243,193,0,0,0,96,248,253,223,134,0,0,0,0,0,8,28,62,127,0
1090 DATA 0,8,28,62,0,16,56,124,16,56,124,0,8,28,62,0,0,0,0,8,28,62,8,0
1100 DATA 0,16,56,124,16,0,0,0,0,8,28,62,127,8,0,0,24,48,48,48,24,12,12,24
1110 DATA 0,0,48,249,207,6,0,0,0,12,30,179,225,64,0,0,24,24,28,15,3,0,0,0
1120 DATA 24,12,24,176,224,64,0,0,0,0,96,240,152,12,12,24,0,0,0,3,31,60,48,24
1130 DATA 255,255,207,129,0,0,0,0,255,255,255,255,126,24,0,0,247,231,195,129,0,0,0,0
1140 DATA 255,255,207,135,2,0,0,0,15,31,15,31,63,31,15,15,15,7,3,3,1,3,7,15
1150 DATA 15,31,15,7,7,3,7,15,15,31,63,127,127,47,15,15,0,16,56,30,255,255,255,255
1160 DATA 0,0,0,0,131,153,189,255,0,56,112,112,243,249,253,255,0,0,24,126,255,255,255,255
1170 DATA 240,252,248,240,224,128,192,240,240,248,248,252,254,254,248,240,240,240,224,224,192,224,224,240
1180 DATA 240,224,224,240,248,252,248,240,240,224,192,224,241,255,255,255,15,31,63,127,255,255,255,255
1190 DATA 255,255,255,255,248,240,224,240,255,255,255,191,31,63,63,15,0,68,40,16,0,34,20,8
1200 DATA 0,28,62,62,62,127,127,0,34,20,8,0,68,40,16,0,0,39,127,122,112,80,80,0
1210 DATA 0,128,72,60,28,28,62,119,0,54,127,127,62,28,8,0,24,24,24,31,31,24,24,24
1220 DATA 3,3,3,3,3,3,3,3,24,24,24,248,248,0,0,0,24,24,24,248,248,24,24,24
1230 DATA 0,0,0,248,248,24,24,24,3,7,14,28,56,112,224,192,192,224,112,56,28,14,7,3
1240 DATA 1,3,7,15,31,63,127,255,0,0,0,0,15,15,15,15,128,192,224,240,248,252,254,255
1250 DATA 15,15,15,15,0,0,0,0,240,240,240,240,0,0,0,0,255,255,0,0,0,0,0,0
1260 DATA 0,0,0,0,0,0,255,255,0,0,0,0,240,240,240,240,0,28,28,119,119,8,28,0
1270 DATA 0,0,0,31,31,24,24,24,0,0,0,255,255,0,0,0,24,24,24,255,255,24,24,24
1280 DATA 0,0,60,126,126,126,60,0,0,0,0,0,255,255,255,255,192,192,192,192,192,192,192,192
1290 DATA 0,0,0,255,255,24,24,24,24,24,24,255,255,0,0,0,240,240,240,240,240,240,240,240
1300 DATA 24,24,24,31,31,0,0,0,120,96,120,96,126,24,30,0,0,24,60,126,24,24,24,0
1310 DATA 0,24,24,24,126,60,24,0,0,24,48,126,48,24,0,0,0,24,12,126,12,24,0,0
1320 DATA 0,24,60,126,126,60,24,0,0,0,60,6,62,102,62,0,0,96,96,124,102,102,124,0
1330 DATA 0,0,60,96,96,96,60,0,0,6,6,62,102,102,62,0,0,0,60,102,126,96,60,0
1340 DATA 0,14,24,62,24,24,24,0,0,0,62,102,102,62,6,124,0,96,96,124,102,102,102,0
1350 DATA 0,24,0,56,24,24,60,0,0,6,0,6,6,6,6,60,0,96,96,108,120,108,102,0
1360 DATA 0,56,24,24,24,24,60,0,0,0,102,127,127,107,99,0,0,0,124,102,102,102,102,0
1370 DATA 0,0,60,102,102,102,60,0,0,0,124,102,102,124,96,96,0,0,62,102,102,62,6,6
1380 DATA 0,0,124,102,96,96,96,0,0,0,62,96,60,6,124,0,0,24,126,24,24,24,14,0
1390 DATA 0,0,102,102,102,102,62,0,0,0,102,102,102,60,24,0,0,0,99,107,127,62,54,0
1400 DATA 0,0,102,60,24,60,102,0,0,0,102,102,102,62,12,120,0,0,126,12,24,48,126,0
1410 DATA 0,24,60,126,126,24,60,0,24,24,24,24,24,24,24,24,0,0,0,24,24,0,0,0
1420 DATA 8,24,56,120,56,24,8,0,16,24,28,30,28,24,16,0
</pre>

<h3>MIDDL5.FNT</h3>
<p>

![image](https://github.com/billlange1968/Mapmaker/assets/3913623/660edc0e-d803-49be-9d42-d9109603a89d)  
 <strong>MIDDL5.FNT Characters 0-118 In Graphics Mode 1+16</strong> 
</p>
<pre>
1000 DATA 0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,85,127,93,127,127,99,99,99
1010 DATA 118,6,224,12,96,102,6,48,192,224,112,58,28,14,22,0,32,112,248,0,8,28,62,0
1020 DATA 8,28,62,0,32,112,248,0,0,16,56,124,254,0,0,0,0,48,48,0,48,48,0,0
1030 DATA 27,27,0,27,27,0,0,0,219,219,0,219,219,0,0,0,219,219,0,219,219,0,219,219
1040 DATA 32,112,248,32,8,28,62,8,8,28,62,8,32,112,248,32,4,14,31,4,16,56,124,16
1050 DATA 16,8,4,4,3,0,0,0,8,8,16,17,10,4,0,0,16,12,4,2,1,0,0,0
1060 DATA 16,8,8,4,2,4,8,16,8,24,16,16,48,32,32,16,8,16,32,32,16,16,8,8
1070 DATA 16,12,4,8,16,32,32,16,16,32,32,16,8,8,8,16,16,16,8,8,144,96,0,0
1080 DATA 0,0,0,0,3,12,16,16,0,0,0,3,204,48,0,0,0,0,192,112,19,12,0,0
1090 DATA 0,0,54,201,0,0,0,0,0,0,0,192,48,8,4,8,0,0,0,128,96,16,8,8
1100 DATA 0,0,0,192,32,16,8,8,0,0,192,51,18,12,8,16,15,15,31,31,6,0,0,0
1110 DATA 31,15,15,30,18,0,0,0,7,15,15,28,16,32,0,0,31,31,15,1,0,0,0,0
1120 DATA 31,31,15,7,3,7,31,15,7,3,15,7,15,7,31,15,7,3,3,1,15,31,63,15
1130 DATA 7,31,15,31,63,255,255,255,7,7,3,31,63,255,255,255,224,240,248,254,254,255,255,255
1140 DATA 240,240,224,244,255,255,255,255,0,0,16,28,15,7,7,15,0,0,0,4,15,7,31,7
1150 DATA 0,0,0,73,203,255,255,255,248,240,224,192,248,240,224,224,240,224,192,192,224,240,240,224
1160 DATA 240,240,248,224,192,240,248,240,255,255,255,254,248,240,248,240,255,255,255,244,224,224,248,240
1170 DATA 255,255,254,232,224,240,240,224,0,0,0,208,248,252,240,224,0,4,28,248,240,224,224,240
1180 DATA 240,224,248,248,112,64,0,0,224,240,248,120,96,0,0,0,224,240,248,160,0,0,0,0
1190 DATA 255,255,243,225,129,0,0,0,255,255,219,145,0,0,0,0,255,255,187,185,32,0,0,0
1200 DATA 255,255,255,191,63,31,7,7,255,255,159,143,15,7,7,7,255,255,215,131,3,15,3,7
1210 DATA 255,255,255,159,31,31,7,15,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255
1220 DATA 85,127,93,127,127,99,99,99,118,6,224,12,96,102,6,48,0,0,50,0,20,64,16,0
1230 DATA 32,112,248,0,8,28,62,0,8,28,62,0,32,112,248,0,0,16,56,124,254,0,0,0
1240 DATA 0,0,240,0,240,0,0,0,0,0,255,0,255,0,0,0,0,0,255,0,255,0,255,0
1250 DATA 255,0,255,0,255,0,255,0,32,112,248,32,8,28,62,8,8,28,62,8,32,112,248,32
1260 DATA 4,14,31,4,16,56,124,16,16,8,4,4,3,0,0,0,8,8,16,17,10,4,0,0
1270 DATA 16,12,4,2,1,0,0,0,16,8,8,4,2,4,8,16,8,24,16,16,48,32,32,16
1280 DATA 8,16,32,32,16,16,8,8,16,12,4,8,208,96,0,0,16,32,32,64,128,0,0,0
1290 DATA 16,16,8,8,144,96,0,0,0,0,0,0,3,12,16,16,0,0,0,3,12,8,8,16
1300 DATA 0,0,0,0,3,4,4,8,0,0,54,201,0,0,0,0,0,0,0,192,51,12,0,0
1310 DATA 0,0,0,128,97,18,12,0,0,0,0,192,32,16,8,8,0,0,192,48,16,8,8,16
1320 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1330 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1340 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1350 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1360 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1370 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1380 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1390 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1400 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1410 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1420 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0 
</pre>

<h3>SOUTH5.FNT</h3>
<p>

![image](https://github.com/billlange1968/Mapmaker/assets/3913623/7c0a8fa9-2a21-4945-82e5-e5b9516b59e6)  
 <strong>SOUTH5.FNT Characters 0-118 In Graphics Mode 1+16</strong> 
</p>
<pre>
1000 DATA 0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,85,127,93,127,127,99,99,99
1010 DATA 112,5,181,52,0,118,38,48,192,224,112,58,28,14,22,0,32,112,248,0,8,28,62,0
1020 DATA 8,28,62,0,32,112,248,0,0,16,56,124,254,0,0,0,0,0,0,216,216,0,0,0
1030 DATA 0,0,0,216,216,0,216,216,0,0,0,219,219,0,219,219,219,219,0,219,219,0,219,219
1040 DATA 32,112,248,32,8,28,62,8,8,28,62,8,32,112,248,32,4,14,31,4,16,56,124,16
1050 DATA 16,8,8,12,3,0,0,0,8,8,16,17,14,0,0,0,16,8,4,3,0,0,0,0
1060 DATA 16,8,8,4,4,4,8,16,8,16,16,8,16,32,32,16,8,16,32,48,16,24,8,8
1070 DATA 16,12,4,24,224,0,0,0,0,0,0,3,4,12,8,16,0,0,48,219,6,0,0,0
1080 DATA 0,0,0,193,50,12,0,0,0,0,0,128,103,24,0,0,0,0,2,205,112,0,0,0
1090 DATA 0,0,48,200,7,0,0,0,0,0,0,224,32,16,8,8,0,0,0,224,16,8,8,16
1100 DATA 8,16,56,197,2,0,0,0,16,8,8,200,112,8,8,16,248,252,244,240,252,248,240,240
1110 DATA 15,31,15,3,7,15,31,15,15,3,7,7,15,3,31,7,7,15,15,31,63,255,255,255
1120 DATA 7,31,3,7,63,255,255,255,7,7,3,15,63,255,255,255,15,7,3,7,39,247,255,255
1130 DATA 15,7,7,15,159,223,255,255,224,240,248,252,255,255,255,255,248,240,248,254,254,255,255,255
1140 DATA 248,240,224,240,253,255,255,255,0,0,16,25,15,7,7,15,0,0,0,4,15,7,15,7
1150 DATA 0,0,0,5,15,3,15,31,0,0,0,9,15,3,3,15,0,0,0,194,242,255,255,255
1160 DATA 0,0,0,0,54,127,255,255,0,0,0,11,63,191,255,255,0,0,24,26,62,255,255,255
1170 DATA 0,0,0,131,231,247,255,255,224,240,252,248,240,240,224,240,255,255,255,249,240,240,224,240
1180 DATA 255,255,247,225,192,240,224,248,255,255,241,241,192,224,192,224,0,0,0,144,252,252,240,224
1190 DATA 0,4,12,248,248,240,224,240,240,224,240,248,80,64,0,0,224,240,248,224,96,0,0,0
1200 DATA 240,240,248,48,0,0,0,0,255,255,251,249,177,0,0,0,255,255,239,102,32,0,0,0
1210 DATA 255,255,255,253,153,8,0,0,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255
1220 DATA 85,127,93,127,127,99,99,99,112,5,181,52,0,118,38,48,0,2,8,2,34,8,36,0
1230 DATA 32,112,248,0,8,28,62,0,8,28,62,0,32,112,248,0,0,16,56,124,254,0,0,0
1240 DATA 0,0,240,0,240,0,0,0,0,0,255,0,255,0,0,0,0,0,255,0,255,0,255,0
1250 DATA 255,0,255,0,255,0,255,0,32,112,248,32,8,28,62,8,8,28,62,8,32,112,248,32
1260 DATA 4,14,31,4,16,56,124,16,16,8,8,12,3,0,0,0,8,8,16,17,14,0,0,0
1270 DATA 16,8,4,3,0,0,0,0,16,8,8,4,4,4,8,16,8,16,16,8,16,32,32,16
1280 DATA 8,16,32,48,16,24,8,8,16,12,4,24,224,0,0,0,16,48,32,64,128,0,0,0
1290 DATA 8,8,16,16,144,96,0,0,0,0,0,0,7,12,24,16,0,0,0,3,4,12,8,16
1300 DATA 0,0,0,0,1,6,4,8,0,0,48,219,6,0,0,0,0,0,0,193,50,12,0,0
1310 DATA 0,0,0,128,103,24,0,0,0,0,0,224,32,16,8,8,0,0,0,224,16,8,8,16
1320 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1330 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1340 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1350 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1360 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1370 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1380 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1390 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1400 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1410 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
1420 DATA 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
</pre>

<h3>WFTFNT.FNT</h3>
<p>

![image](https://github.com/billlange1968/Mapmaker/assets/3913623/8a1be599-cd77-4961-926b-a3da00da751b)  
 <strong>WFTFNT.FNT Characters 0-118 In Graphics Mode 1+16</strong> 
</p>
<pre>
 1000 DATA 0,0,0,0,0,0,0,0,0,16,56,124,0,4,14,31,0,8,28,62,0,4,14,31
1010 DATA 0,4,14,31,0,8,28,62,0,16,56,124,0,8,28,62,0,8,28,62,127,0,0,0
1020 DATA 0,0,0,8,28,62,127,0,2,90,0,25,216,0,218,80,26,26,0,91,90,0,91,0
1030 DATA 90,91,0,75,74,0,88,24,64,91,0,219,210,0,89,64,224,240,248,252,255,120,0,0
1040 DATA 255,255,254,28,16,24,8,8,0,0,96,152,15,8,16,16,16,16,32,16,9,6,0,0
1050 DATA 16,16,16,8,15,0,0,0,8,8,16,33,66,36,56,0,16,12,2,1,0,0,0,0
1060 DATA 16,16,12,2,1,0,0,0,8,16,32,32,16,8,4,8,16,8,8,4,4,12,16,16
1070 DATA 16,16,32,32,16,16,8,8,8,4,4,4,8,8,4,8,8,24,32,32,224,0,0,0
1080 DATA 8,8,4,6,226,28,0,0,8,4,4,196,56,0,0,0,0,0,0,3,28,32,16,16
1090 DATA 0,0,28,35,64,64,32,16,0,0,0,7,4,8,8,8,0,24,38,193,0,0,0,0
1100 DATA 0,0,0,131,70,56,0,0,0,0,0,195,34,36,24,0,0,0,24,100,130,6,8,8
1110 DATA 0,0,0,0,192,32,16,16,0,0,48,200,8,16,16,16,0,0,0,192,32,32,48,8
1120 DATA 248,240,224,250,255,255,255,255,248,224,192,224,241,247,255,255,248,248,240,224,224,240,240,224
1130 DATA 224,224,240,248,248,248,240,240,224,248,232,192,224,0,0,0,248,248,240,240,192,0,0,0
1140 DATA 7,7,15,5,0,0,0,0,7,15,31,31,30,6,0,0,255,255,255,253,224,224,240,240
1150 DATA 255,255,255,252,252,248,224,224,255,255,255,243,96,0,0,0,255,255,255,255,63,24,16,0
1160 DATA 15,15,31,15,7,15,31,15,7,7,3,23,31,15,3,7,0,0,0,0,12,31,31,15
1170 DATA 0,0,0,0,1,3,3,15,255,255,255,63,15,31,15,15,255,255,255,127,63,31,63,31
1180 DATA 15,31,31,15,135,255,255,255,7,15,31,31,255,255,255,255,0,0,0,5,207,255,255,255
1190 DATA 0,0,0,193,231,247,255,255,0,0,0,0,128,224,248,224,0,0,0,0,48,248,248,240
1200 DATA 0,127,65,73,85,73,65,127,0,127,99,85,73,85,99,127,0,127,65,93,85,93,65,127
1210 DATA 255,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,16,56,124,0,4,14,31
1220 DATA 0,8,28,62,0,4,14,31,0,4,14,31,0,8,28,62,0,16,56,124,0,8,28,62
1230 DATA 0,8,28,62,127,0,0,0,0,0,0,8,28,62,127,0,66,90,0,17,88,0,218,24
1240 DATA 2,218,0,91,91,0,90,0,24,91,0,75,90,0,91,8,16,91,0,218,210,0,89,88
1250 DATA 224,240,248,252,255,120,0,0,255,255,254,28,16,24,8,8,0,0,96,152,15,8,16,16
1260 DATA 16,16,32,16,9,6,0,0,16,16,16,8,15,0,0,0,8,8,16,33,66,36,56,0
1270 DATA 16,8,6,1,0,0,0,0,16,16,12,4,7,0,0,0,16,16,32,32,32,24,4,8
1280 DATA 16,16,24,4,4,12,8,16,8,8,4,4,2,2,12,8,8,4,4,4,56,32,48,8
1290 DATA 8,24,32,32,224,0,0,0,8,8,4,6,226,28,0,0,8,4,4,196,56,0,0,0
1300 DATA 0,0,0,3,28,32,16,16,0,0,28,35,64,64,32,16,0,0,0,7,4,8,8,8
1310 DATA 0,24,38,193,0,0,0,0,0,0,0,131,70,56,0,0,0,0,0,195,34,36,24,0
1320 DATA 0,0,24,100,130,6,8,8,0,0,0,0,192,32,16,16,0,0,48,200,8,16,16,16
1330 DATA 0,0,0,192,32,32,48,8,248,240,224,250,255,255,255,255,248,224,192,224,241,247,255,255
1340 DATA 248,248,240,224,224,240,240,224,224,224,240,248,248,248,240,240,224,248,232,192,224,0,0,0
1350 DATA 248,248,240,240,192,0,0,0,7,7,15,5,0,0,0,0,7,15,31,31,30,6,0,0
1360 DATA 255,255,255,253,224,224,240,240,255,255,255,252,252,248,224,224,255,255,255,243,96,0,0,0
1370 DATA 255,255,255,255,63,24,16,0,15,15,31,15,7,15,31,15,7,7,3,23,31,15,3,7
1380 DATA 0,0,0,0,12,31,31,15,0,0,0,0,1,3,3,15,255,255,255,63,15,31,15,15
1390 DATA 255,255,255,127,63,31,63,31,15,31,31,15,135,255,255,255,7,15,31,31,255,255,255,255
1400 DATA 0,0,0,5,207,255,255,255,0,0,0,193,231,247,255,255,0,0,0,0,128,224,248,224
1410 DATA 0,0,0,0,48,248,248,240,0,127,65,73,85,73,65,127,0,127,99,85,73,85,99,127
1420 DATA 0,127,65,93,85,93,65,127,255,255,255,255,255,255,255,255
</pre>

<h2>Appendix C: Character Set Editors</h2> 
<a href="https://http://www.atarimania.com/utility-atari-400-800-xl-xe-instedit_28869.html">Instedit</a><br/>    
<a href="http://www.atarimania.com/utility-atari-400-800-xl-xe-iridis-2_29794.html">Fontedit</a><br/>    
<a href="http://www.atarimania.com/utility-atari-400-800-xl-xe-graphic-generator_20523.html">Graphics Generator</a><br/>    
<a href="https://archive.org/details/1983-02-compute-magazine/page/n155/mode/1up">SuperFont Plus</a><br/>    
 
<h2>Bibliography</h2>

<p>The following works can help users wanting to learn more about the concepts used in <i>Mapmaker</i>. Not included are the many fine articles that have appeared in periodicals that focus on the ATARI Computer. Sources are still scanty, but the list is growing.</p>

<p>&nbsp;&nbsp;&nbsp;&nbsp;Chen, Amy et al., <i><a href="https://archive.org/details/ataribooks-de-re-atari/mode/1up">De Re ATARI, ATARI Program Exchange</a></i> (APX-90008), 1981.</p>
<p>&nbsp;&nbsp;&nbsp;&nbsp;Crawford, Chris, <i><a href="https://archive.org/details/APXSourceCodeForEasternFront1941Rev2/mode/1up">Source Code for Eastern Front (1941)</a></i>, ATARI Program Exchange (APX-20095), 1981.</p>
<p>&nbsp;&nbsp;&nbsp;&nbsp;Inman, Don and Kurt Inman, <i><a href="https://archive.org/details/ataribooks-the-atari-assembler/mode/1up">The ATARI Assembler</a></i>, Reston Publishing Company Inc., 1981.</p>
<p>&nbsp;&nbsp;&nbsp;&nbsp;Lock, Robert, ed., <i><a href="https://archive.org/details/Computes_First_Book_of_Atari/mode/1up">COMPUTE'S First Book of ATARI</a></i>, Small Systems Services, Inc., 1981.</p>
<p>&nbsp;&nbsp;&nbsp;&nbsp;Moore, Herb, Judy Lower and Bob Albrecht, <i><a href="https://archive.org/details/ataribooks-atari-sound-and-graphics/mode/1up">ATARI Sound and Graphics</a></i>, John Wiley & Sons, Inc., 1982.</p>
<p>&nbsp;&nbsp;&nbsp;&nbsp;Poole, Lon, Martin McNiff & Steven Cook. <i><a href="https://archive.org/details/ataribooks-your-atari-computer-xl-edition/mode/1up">Your ATARI Computer</a></i>, Osborne/McGraw-Hill, 1982.</p>

<h2>Reference</h2>

<a href="http://www.atarimania.com/game-atari-400-800-xl-xe-mapmaker_3141.html">APX Mapmaker</a><br/>
<a href="https://archive.org/details/APXMapmakerType5">APX <i>Mapmaker</i> Manual<a/><br/>
<a href="https://archive.org/details/APXMapmakerType5">Altirra, an 8-bit Atari computer emulator<a/><br/>
 

