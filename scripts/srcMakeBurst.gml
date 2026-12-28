///srcMakeBurst ( spwX , spwY , amount , spwObj )
var spwX=argument[0];
var spwY=argument[1];
var amount=argument[2];
var spwObj=argument[3];

for(var i=0;i<amount;i++){
    a=instance_create_ext(spwX,spwY,spwObj,random_range(2,3.5),random(360),random_range(0.3,0.7),"")
    a.image_index=8
    script_execute_delayed(instance_fade_out,200,self,40)
}
