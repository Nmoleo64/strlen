.text
.globl strlen2                  # make the strlen2 symbol visible to the linker
.type  strlen2, @function       # mark the strlen2 symbol as a function

strlen2:
    xor rax, rax                # set rax to 0

    

    ret                         # return to caller function
    .size strlen2, .-strlen2    # tells the assembler the size of the strlen2 function

# RDI will contain a pointer to the memory location storing the first character of the input string