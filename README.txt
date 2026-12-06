SUPER MARIO (NASM, DOSBox)
==========================

1) DOSBox mein chalane ka tareeqa (NASM ki zaroorat NAHI, supermario.com ready hai)
   DOSBox kholein aur ye likhein (apna folder path likhein):

       mount c "D:\nasm\super new path\super"
       c:
       supermario.com

   Agar game slow lage:  Ctrl+F12 dabayein (cycles barhane ke liye)
   ya DOSBox mein ye likhein:   config -set cpu cycles=max
   ya  dosbox -conf mario.conf   (is folder se chalayein, cycles=max already set hai)

2) Controls
   Left / Right   chalna
   Space ya Up    jump (der tak dabayein = ooncha jump)
   Shift / Ctrl   daudna
   P              pause
   Enter          start / restart
   Esc            quit

3) Game
   - Goomba/Koopa ke upar kood kar unhe maarein (Koopa shell ko laat maar sakte hain)
   - ? block neeche se maarein: coin ya mushroom (mushroom = HP 2, bricks tod sakte hain)
   - 100 coins = 1 extra life.  Flag tak pahunchein = level complete (time bonus milta hai)

4) Dobara build karna (sirf Windows mein, DOSBox ke ANDAR nahi!)
   build.bat double-click karein.  NASM installed aur PATH mein hona chahiye.
   Command:  nasm -f bin main.asm -o supermario.com
