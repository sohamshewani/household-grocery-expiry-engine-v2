# Makefile for household-grocery-expiry-engine

CFLAGS=-Wall -Wextra -Werror -std=c11

all: main

main: src/main.o
	gcc $(CFLAGS) -o $@ $^ -lm

clean:
	rm -f main src/main.o

src/main.o: src/main.c include/config.h
	gcc $(CFLAGS) -c $< -o $@