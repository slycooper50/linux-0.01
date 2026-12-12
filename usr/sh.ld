SECTIONS {
  . = 0x0;
  .hdr : {
    LONG(0x0000010b); /* ZMAGIC */
    LONG(0x1000);     /* a_text = 4096 */
    LONG(0x1000);     /* a_data = 4096 */
    LONG(0x0);        /* a_bss  = 0 */
    LONG(0x0);        /* a_syms = 0 */
    LONG(0x0);        /* a_entry = 0x0 */
    LONG(0x0);        /* a_trsize = 0 */
    LONG(0x0);        /* a_drsize = 0 */
    . = 1024;
  }
  .text 0x0 : AT(1024) { crt0.o(.text) *(.text*) . = 4096; }
  .data 0x1000 : AT(5120) { *(.rodata*) *(.data*) *(.bss*) *(COMMON) . = 4096; }
  /DISCARD/ : { *(.note*) *(.comment*) *(.eh_frame*) }
}
