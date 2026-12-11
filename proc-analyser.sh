#!/bin/bash

echo -e "----- PYTHON PROCESSES AND ITS COUNT -----"
ps aux | grep python
echo "==============================================="
echo "python process count:- "
ps aux | grep python | wc -l

echo -e "----- TOP FIVE PROCESSES BASED ON MEMORY -----"
ps aux --sort=%mem | head -n 5

echo -e "------ TOP FIVE PROCESSES BASED ON CPU USAGE -----"
ps aux --sort=%cpu | head -n 5



