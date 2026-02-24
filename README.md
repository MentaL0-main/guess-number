# Guess Number

Simple console game 'Guess Number' written in NetWide Assembly.

![gameplay](screenshot/gameplay)

## Requirements
- nasm
- ld
- git
- x86-64 architecture
- linux

## How to play
- The computer guesses a number from **1-100**.
- You have **7 tries** to guess.
- Enter numbers -> get hints: **too low**, **too high** and **correct**!
- Win if you guess within 7 tries.

## Quick Start
Paste this code in your shell:
```bash
# Clone repo
git clone https://github.com/mental0-main/guess-number.git

# Move in folder
cd guess-number

# Compile
nasm -f elf64 main.asm -o main.o

# Link
ld -o main main.o

# Execute
./main
```

## License
This project licensed under the **MIT License**.
