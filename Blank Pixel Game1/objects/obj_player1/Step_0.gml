/// @description Insert description here
// You can write your code in this editor

depth = room_height+1 - y;

if (place_meeting(x,y,obj_elevate)){
depth -= 16;}

move_speed = 2;
hsp = 0;
vsp = 0;

if keyboard_check(ord("D")){hsp = move_speed;}
if keyboard_check(ord("A")){hsp = -move_speed;}
if keyboard_check(ord("W")){vsp = -move_speed;}
if keyboard_check(ord("S")){vsp = move_speed;}



//hor col
if (place_meeting(x+hsp,y,obj_wall)){
while(!place_meeting(x+sign(hsp),y,obj_wall)){
x += sign(hsp);}
hsp = 0;}

//Vert col
if (place_meeting(x,y+vsp,obj_wall)){
while(!place_meeting(x,y+sign(vsp),obj_wall)){
y += sign(vsp);}
vsp = 0;}


x += hsp;
y += vsp;


