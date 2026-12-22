#!/bin/bash

while true
do
    echo "1 - seštevanje"
    echo "2 - odštevanje"
    echo "3 - množenje"
    echo "4 - deljenje"
    echo "0 - izhod"

    read choice

    if [ "$choice" = "0" ]; then
        break
    fi

    echo "Vnesi prvo število:"
    read a

    echo "Vnesi drugo število:"
    read b

    case $choice in
        1)
            echo "Rezultat: $((a + b))"
            ;;
        2)
            echo "Rezultat: $((a - b))"
            ;;
        3)
            echo "Rezultat: $((a * b))"
            ;;
        4)
            if [ "$b" -eq 0 ]; then
                echo "Deljenje z nič ni dovoljeno."
            else
                echo "Rezultat: $((a / b))"
            fi
            ;;
        *)
            echo "Napačna izbira."
            ;;
    esac
done
