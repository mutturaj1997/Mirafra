ENTRY(Reset_Handler)

/* ================= MEMORY MAP ================= */
MEMORY
{
  FLASH   (rx)  : ORIGIN = 0x08000000, LENGTH = 64K
  SRAM    (rwx) : ORIGIN = 0x20000000, LENGTH = 19K
  RESERVED(rw)  : ORIGIN = 0x20004C00, LENGTH = 1K
}

/* ================= SECTIONS ================= */
SECTIONS
{
  /* Interrupt vector table */
  .isr_vector :
  {
    KEEP(*(.isr_vector))
    . = ALIGN(4);
  } > FLASH

  /* Code + Read-only data */
  .text :
  {
    *(.text)
    *(.text.*)
    *(.init)
    *(.fini)
    *(.rodata)
    *(.rodata.*)
    . = ALIGN(4);
    _etext = .;
  } > FLASH

  /* Load address for data */
  _la_data = LOADADDR(.data);

  /* Initialized data */
  .data :
  {
    . = ALIGN(4);
    _sdata = .;

    *(.data)
    *(.data.*)

    . = ALIGN(4);
    _edata = .;
  } > SRAM AT > FLASH

  /* Uninitialized data */
  .bss :
  {
    . = ALIGN(4);
    _sbss = .;
    __bss_start__ = _sbss;

    *(.bss)
    *(.bss.*)
    *(COMMON)

    . = ALIGN(4);
    _ebss = .;
    __bss_end__ = _ebss;
  } > SRAM

  /* Custom variable section */
  .var_x_section :
  {
    . = ALIGN(4);
    _svar_x = .;

    *(.var_x_section)

    . = ALIGN(4);
    _evar_x = .;
  } > SRAM

  /* Reserved memory (NOLOAD → not initialized) */
  .my_reserved (NOLOAD) :
  {
    . = ALIGN(4);
    _my_reserved_start = .;

    . = . + 1024;   /* reserve full 1KB */

    _my_reserved_end = .;
  } > RESERVED

  /* End of RAM */
  ._end :
  {
    . = ALIGN(4);
    end = .;
    __end__ = .;
  } > SRAM
}
