#!/bin/bash

# school report card Generator

echo "=====School Report Card====="

#student details
read -p "Name: " name
read -p "Roll Number: " roll_number

#subject marks
read -p "english: " english
read -p "mathematics: " mathematics
read -p "marathi: " marathi
read -p "chemistry: " chemistry
read -p "physics: " physics

#calculate total
total=$((english + mathematics  + marathi + chemistry + physics))

#calculate percentage
percentage=$((total *  100 / 500))

#Grade calculation
if [ $percentage -ge 90 ]; then
   grade="A+"
elif [ $percentage -ge 80 ]; then
    grade="A"
elif [ $percentage -ge 70 ]; then
    grade="B"
elif [ $percentage -ge 60 ]; then
    grade="C"
elif [ $percentage -ge 50 ]; then
    grade="D"
else
    grade="Fail"
fi

#Display report
echo "----------------------------------"
echo "=====Student Report Card====="
echo "Name      :"$name
echo "Roll No   :"$roll_number
echo "English   :"$english
echo "Mathematics :"$mathematics
echo "Marathi   :"$marathi
echo "Chemistry :"$chemistry
echo "Physics   :"$physics
echo "----------------------------------"
echo "Total Marks :"$total
echo "Percentage  :"$percentage%
echo "Grade       :"$grade
