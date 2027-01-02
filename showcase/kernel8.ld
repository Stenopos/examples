/* The Raspberry Pi 3/4 firmware loads kernel8.img at 0x80000 and jumps to
   its first byte: _start's section (.text.boot) goes first. */
ENTRY(_start)
SECTIONS
{
    . = 0x80000;
    .text : { KEEP(*(.text.boot)) *(.text .text.*) }
    .rodata : { *(.rodata .rodata.*) }
    .data : { *(.data .data.*) }
    .bss : { __bss_start = .; *(.bss .bss.* COMMON) __bss_end = .; }
    . = ALIGN(16);
    . = . + 0x10000;
    __stack_top = .;
}
