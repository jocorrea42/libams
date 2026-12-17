; ssize_t ft_write(int fd, void *buf, size_t count)
; En error: devuelve -1 y fija errno (subject libasm).

global ft_write
extern __errno_location

section .text

ft_write:
    mov     rax, 1          ; numero de syscall
    syscall
    cmp     rax, 0
    jge     .done               ; rax >= 0: exito
    neg     rax                 ; rax = codigo de error positivo
    push    rax                 ; guardar errno y alinear la pila
    call    __errno_location wrt ..plt
    pop     rcx
    mov     [rax], ecx          ; *errno = codigo
    mov     rax, -1
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
