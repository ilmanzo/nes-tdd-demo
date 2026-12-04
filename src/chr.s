; graphics ROM: nesdoug's Alpha.chr (MIT, see assets/LICENSE-nesdoug.txt)
; tile index == ASCII code, 8 KB = both pattern tables
.section .chr_rom,"a",@progbits
.incbin "assets/Alpha.chr"
