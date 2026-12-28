///srcPuff( spwX, spwY, amount, spwObj )
var spwX=argument[0];
var spwY=argument[1];
var amount=argument[2];
var spwObj=argument[3];

for(var i=0;i<amount;i++){
    a=instance_create_ext(spwX,spwY,spwObj,random_range(1,3),random(360),random_range(0.3,0.6),"")
    a.image_alpha=0.7
    a.sprite_index=sprPCircle
    a.image_index=8
    instance_fade_out(a,random_range(40,50))  
}
