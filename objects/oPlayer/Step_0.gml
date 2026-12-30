var _left   = keyboard_check(ord("A"));
var _right  = keyboard_check(ord("D"));

// Movimento e Colisão Horizontal

var _moveX   = (_right - _left) * spd;

if(_moveX == 0){
    hspd = lerp(hspd, 0, dcc);
}else{
    image_xscale = sign(_moveX);
    hspd = lerp(0, _moveX, acc);
}

if(place_meeting(x + hspd, y, oSolido)){
    while(!place_meeting(x + sign(hspd), y, oSolido)) {
    	x += sign(hspd);
    }
    hspd = 0;
}
x+=hspd;



// Movimento e Colisão Vertical

vspd += GRAV; 
var _jump   = keyboard_check(vk_space);
var _isOnGround = place_meeting(x, y + 1, oSolido);
if(_jump and _isOnGround){
    vspd += jumpHeight;
}



if(place_meeting(x, y + vspd, oSolido)){
    while (!place_meeting(x, y + sign(vspd), oSolido)) {
    	 y += sign(vspd);
    }
    vspd = 0;
}


y+=vspd;