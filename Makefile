default: all

all: servidor cliente

servidor: servidor_sdtp.o sdtp.o
	gcc servidor_sdtp.o sdtp.o -o servidor_sdtp

cliente: cliente_sdtp.o sdtp.o
	gcc cliente_sdtp.o sdtp.o -o cliente_sdtp
	
cliente_sdtp.o: cliente_sdtp.c
	gcc -c cliente_sdtp.c

servidor_sdtp.o: servidor_sdtp.c
	gcc -c servidor_sdtp.c

sdtp.o: sdtp.c sdtp.h
	gcc -c sdtp.c
