#!/bin/bash

for user in root admin ubuntu; do
    count=$(grep "$user" classwork.log | wc -l)
    echo "User $user appears $count times"
done
