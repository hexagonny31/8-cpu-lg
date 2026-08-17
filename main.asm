; program to output "Hello world!"
output = 0xfeff             ; memory-mapped output
loop:
    LOD [pointer]           ; load the character into the accumulator
    ADD #0                  ; check for null terminator
    BRZ end
    STO output              ; output the character
    LOD pointer             ; increment the pointer
    ADD #1
    STO pointer
    JMP LOOP                ; repeat
end:
    JMP end                 ; infinite loop (simulates halt instruction)
pointer:
    .data message           ; pointer to use for string reads
message
    .data "Hello world!\0"    ; string to output to the console


truths
    designing a cpu
    i love coding
lie
    i love calculus