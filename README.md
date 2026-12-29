TOM - Tilt tO Move :  

  • is a 3D physics-based ball-rolling puzzle game built with Godot Engine.
  • Players tilt a suspended 3D platform to guide a rolling ball safely toward the goal while avoiding red hazard zones and
  • preventing the ball from falling off the edge.

Game Screenshots :

  <img width="1917" height="1140" alt="TOM-UI" src="https://github.com/user-attachments/assets/743a0cbc-f54b-48d2-bda2-3ed1d1f3ee4f" />
  <img width="1917" height="1138" alt="TOM_OPEN F" src="https://github.com/user-attachments/assets/2210c34d-28a2-4120-94f8-4b6d02f798f8" />
  <img width="1917" height="1137" alt="TOM_LOSE F" src="https://github.com/user-attachments/assets/4fafcd15-2d79-4c9b-94a1-eefbdb858b2c" />

Features & Mechanics Coded :

  • Custom Procedural Virtual Joystick : 
      >>Built a dynamic, full-screen touch and mouse joystick from scratch using Godot's _draw() API (draw_circle and draw_arc) that spawns wherever the player touches and emits normalized direction signals.
  • 3D Physics Platform Tilting : 
      >>Smoothly interpolates an AnimatableBody3D platform along the X and Z axes (move_toward) based on player input to roll a RigidBody3D ball using real-time gravity and physics.  
  • Goal & Hazard Detection :
      >>Uses Area3D collision signals to detect when the ball reaches the goal, hits red obstacle boxes, or drops below the fall limit.
  • Complete Game Loop & UI : 
      >>Includes a start menu, instant scene reloading for quick retries, and win/lose result overlays.

Controls:

• Mobile / Touch: Touch and drag anywhere on the screen to spawn the virtual joystick and tilt the platform.
• PC / Mouse: Left-click and drag anywhere on the screen to control the virtual joystick.

How to Play

1. Go to the Releases section on the right side of this repository.
2. Download the Windows build (.exe / .zip) or the Android build (.apk).
3. Extract (if zipped) and launch the game!
Built with Godot_v4.7.2 and GDScript.
