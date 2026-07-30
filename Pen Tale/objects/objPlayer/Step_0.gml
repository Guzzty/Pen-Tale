var _move_speed = 5.5;

var _haxis = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var _vaxis = keyboard_check(ord("S")) - keyboard_check(ord("W"));

x += _haxis * _move_speed;
y += _vaxis * _move_speed;