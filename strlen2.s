.intel_syntax noprefix          # Switch to Intel syntax
.text
.globl strlen2                  # make the strlen2 symbol visible to the linker
.type  strlen2, @function       # mark the strlen2 symbol as a function

# RDI  - input value; pointer to the memory location of the current character within the string
# R10B - temp storage for ASCII characters
# RAX  - return value; number of characters counted so far

strlen2:    xor rax, rax                # set rax to 0
    
.MAIN_LOOP: mov r10b, byte ptr [rdi]    # R10B = mem[RDI]
            cmp r10b, 0x0               # check if the character is a null byte
            jz .DONE                    # break out of loop if we encounter a null byte
            inc rax                     # rax++
            inc rdi                     # rdi++
            jmp .MAIN_LOOP              # return to beginning of loop

.DONE:      ret                         # return to caller function
            .size strlen2, .-strlen2    # tells the assembler the size of the strlen2 function
