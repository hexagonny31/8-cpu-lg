; loop

start:  LOD #1
        STO x
        LOD #0

loop:   ADD x
        BRC inc
        JMP loop

inc:    LOD x
        ADD #1
        STO x
        LOD #0
        JMP loop

x:      .byte 0