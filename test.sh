#!/bin/bash


echo "wellcome to the game please select the charater class:
1 - surya 
2 - jai
3 - eliot"

read class

case $class in 

      1) 
             hp=100 
             ep=100
             speed=300
             ;;
      2)
             hp=90
             ep=90
             speed=200
             ;;
      3)
             hp=80
             ep=80 
             speed=100
             ;;
esac 

echo " your character has $hp hp , $ep ep ,$speed speed all the best "






echo "game starts now"

sleep 3

echo "0 or 1"

read you

beast=$(( $RANDOM % 2 ))

echo $beast

if [[ $beast == $you || $you == "2444" ]]; then
       echo "nama jeichito mara!"
elif [[ $you == "me" ]]; then
       echo "your ar so lucky!"
else
       echo "avan sethutanda!"
fi


