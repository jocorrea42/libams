global ft_strcmp
section .text

ft_strcmp:
    mov     al, [rdi]       ; cargar byte de s1
    mov     cl, [rsi]       ; cargar byte de s2
    cmp     al, cl          ; comparar bytes
    jne     .diff           ; si son distintos, ir a diferencia
    cmp     al, 0           ; si llegamos al fin ('\0'), terminar
    je      .equal
    inc     rdi
    inc     rsi
    jmp     ft_strcmp

.diff:                      ; usamos al y cl (ambos bytes), devolver al - bl como entero con signo
    movzx   eax, al         ; convertir al a 32-bit sin signo
    movzx   ecx, cl
    sub     eax, ecx        ; eax = al - bl
    ret

.equal:
    xor     eax, eax        ; retorno 0
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
