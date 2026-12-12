OUTPUT_FORMAT("binary")

SECTIONS
{
    .header : {
        LONG(0x0410010B)
        LONG(SIZEOF(.text))
        LONG(SIZEOF(.data))
        LONG(SIZEOF(.bss))
        LONG(0)
        LONG(0)
        LONG(0)
        LONG(0)
        . = 1024;
    }

    .text 0x0 : AT(1024) {
        *(.text)
        . = ALIGN(1024);
    }

    .data : AT(1024 + SIZEOF(.text)) {
        *(.data)
    }

    .bss : {
        *(.bss)
    }

    /DISCARD/ : {
        *(.note*)
        *(.comment)
    }
}
