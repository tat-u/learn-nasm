- `nasm -f elf64 filename.asm -l filename.lst`
- `objdump -d -M intel filename.out`
- `readelf -S filename.out`
- `readelf -h filename.out`
- `gcc -S -masm=intel -fno-asynchronous-unwind-tables filename.c`

あとで taskfile みたいなのやりたいな...Makefile でいいかな...
