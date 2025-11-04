//Typewriting animation
//Wrtiten with the help of w3schools
var i=0;
var txt='My name is Maameyaa. I am a 20 year old creative computing student. My current interest lie in User interaction and design and exploring how we can make tech more friendly.My inspiration usually draws from anime, cartoons and nature.Through my work I hope to create designs and art that will bring joy to the people around me !😀  '
var speed= 90;

function typeWriter(){
  if(i<txt.length){
        document.getElementById("Aboutme").innerHTML += txt.charAt(i); i++;
        setTimeout(typeWriter,speed)
    }
 
}


