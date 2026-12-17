; void ft_list_sort(t_list **begin_list, int (*cmp)(void *, void *));
; rdi = t_list **begin_list, rsi = cmp
; Ordena intercambiando los data (bubble sort, como la version original).
; rbx = head y r12 = cmp: callee-saved, intactos tras las llamadas a cmp.
global ft_list_sort

section .text

ft_list_sort:
    cmp rdi, 0
    je .done
    cmp rsi, 0
    je .done
    cmp qword [rdi], 0
    je .done
    push rbx
    push r12
    push r13                    ; 3 pushes: rsp % 16 == 0; push rcx/rdx lo mantiene
    mov rbx, [rdi]              ; head
    mov r12, rsi                ; cmp

.loop_start:
    xor r13d, r13d              ; swapped = 0
    mov rcx, rbx                ; current

.loop_inner:
    cmp rcx, 0
    je .check_swapped
    mov rdx, [rcx + 8]          ; next
    cmp rdx, 0
    je .check_swapped
    mov rdi, [rcx]              ; current->data
    mov rsi, [rdx]              ; next->data
    push rcx
    push rdx
    call r12                    ; cmp(data, next_data)
    pop rdx
    pop rcx
    cmp eax, 0
    jle .no_swap
    mov r8, [rcx]
    mov r9, [rdx]
    mov [rcx], r9
    mov [rdx], r8
    mov r13d, 1                 ; swapped = 1

.no_swap:
    mov rcx, rdx
    jmp .loop_inner

.check_swapped:
    cmp r13d, 1
    je .loop_start
    pop r13
    pop r12
    pop rbx
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
