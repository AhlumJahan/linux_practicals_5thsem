
#!/bin/bash

# 1. Conditional statement

echo "Enter a number:"
read num

if [ "$num" -gt 0 ]; then
    echo "$num is positive."

elif [ "$num" -lt 0 ]; then
    echo "$num is negative."

else
    echo "$num is zero."
fi


# 2. For loop

echo "Numbers from 1 to 5:"

for i in 1 2 3 4 5
do
    echo "$i"
done


# 3. While loop

echo "Countdown from 5 to 1:"

count=5

while [ "$count" -ge 1 ]
do
    echo "$count"
    count=$((count - 1))
done
