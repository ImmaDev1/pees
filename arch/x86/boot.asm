; boot.asm - Pees x86 bootloader
[org 0x7c00]

mov si, msg
print:
    lodsb
    or al, al
    jz done
    mov ah, 0x0e
    int 0x10
    jmp print
done:

; Jump to kernel entry point (kernel_entry)
jmp 0x1000:0

msg db "Booting Pees Kernel (pee-ace) x86...",0

times 510-($-$$) db 0
dw 0xAA55
