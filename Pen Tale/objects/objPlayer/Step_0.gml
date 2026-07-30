var _move_speed = 5.5;

var _up = keyboard_check(ord("W"));
var _down = keyboard_check(ord("S"));
var _left = keyboard_check(ord("A"));
var _right = keyboard_check(ord("D"));

var xinput = _right - _left;
var yinput = _down - _up;

move_and_collide(xinput * _move_speed, yinput * _move_speed, objParede)