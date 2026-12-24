.text
.globl error
error:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif1
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse2
.Lif1:
.Lelse2:
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    movq $1, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl copy_string
copy_string:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    pushq %rax
    movq $1, %rax
    movq %rax, %rcx
    popq %rax
    addq %rcx, %rax
    movq %rax, -16(%rbp)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif3
    leaq .LC0(%rip), %rax
    jmp .Lelse4
.Lif3:
.Lelse4:
    movq %rbp, %rsp
    popq %rbp
    ret
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl new_label
new_label:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    movq $1024, %rax
    movq $32, %rax
    movq %rax, -16(%rbp)
    movq %rbp, %rsp
    popq %rbp
    ret
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl lex
lex:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    movq (%rax), %rax
.Lfor5:
    cmpq $0, %rax
    je .Lend6
.Lstep7:
    jmp .Lfor5
.Lend6:
.Lwhile8:
    cmpq $0, %rax
    je .Land10
    pushq %rax
    popq %rdi
    movl $0, %eax
    call isspace@PLT
    pushq %rax
    movq src(%rip), %rax
    movq %rax, %rcx
    popq %rax
    imulq %rcx, %rax
    cmpq $0, %rax
    je .Land10
    movq $1, %rax
.Land10:
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lend9
    jmp .Lwhile8
.Lend9:
    pushq %rax
    movq $47, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif11
    jmp .Lelse12
.Lif11:
.Lelse12:
    movq $1, %rax
    pushq %rax
    movq $47, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    pushq %rax
    movq %rax, %rcx
    popq %rax
    addq %rcx, %rax
    movq $2, %rax
.Lwhile13:
    cmpq $0, %rax
    je .Land15
    pushq %rax
    movq $10, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Land15
    movq $1, %rax
.Land15:
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lend14
    jmp .Lwhile13
.Lend14:
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl char
char:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    movq (%rax), %rax
    movq %rax, tok_num(%rip)
    movq $10, %rax
    movq %rax, tok(%rip)
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    pushq %rax
    movq src(%rip), %rax
    movq %rax, %rcx
    popq %rax
    imulq %rcx, %rax
    cmpq $0, %rax
    je .Lif16
    jmp .Lelse17
.Lif16:
.Lelse17:
    pushq %rax
    movq $95, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    movq %rax, p(%rip)
    movq $0, %rax
    movq %rax, n(%rip)
.Lwhile18:
    pushq %rax
    movq src(%rip), %rax
    movq %rax, %rcx
    popq %rax
    imulq %rcx, %rax
    cmpq $0, %rax
    je .Lend19
    jmp .Lwhile18
.Lend19:
    pushq %rax
    movq $95, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    pushq %rax
    movq $1, %rax
    movq %rax, %rcx
    popq %rax
    addq %rcx, %rax
    pushq %rax
    movq IDENT_MAX@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setl %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif20
    movq (%rax), %rax
    jmp .Lelse21
.Lif20:
.Lelse21:
    movq (%rax), %rax
    movq $0, %rax
    movq %rax, p(%rip)
    movq (%rax), %rax
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif22
    jmp .Lelse23
.Lif22:
.Lelse23:
    movq %rax, tok(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif24
    jmp .Lelse25
.Lif24:
.Lelse25:
    movq %rax, tok(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif26
    jmp .Lelse27
.Lif26:
.Lelse27:
    movq %rax, tok(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif28
    jmp .Lelse29
.Lif28:
.Lelse29:
    movq %rax, tok(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif30
    jmp .Lelse31
.Lif30:
.Lelse31:
    movq %rax, tok(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif32
    jmp .Lelse33
.Lif32:
.Lelse33:
    movq %rax, tok(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif34
    jmp .Lelse35
.Lif34:
.Lelse35:
    movq %rax, tok(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif36
    jmp .Lelse37
.Lif36:
.Lelse37:
    movq %rax, tok(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif38
    jmp .Lelse39
.Lif38:
.Lelse39:
    movq %rax, tok(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif40
    jmp .Lelse41
.Lif40:
.Lelse41:
    movq %rax, tok(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif42
    jmp .Lelse43
.Lif42:
.Lelse43:
    movq %rax, tok(%rip)
    movq %rax, tok(%rip)
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    pushq %rax
    movq $34, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif44
    movq $1024, %rax
    movq %rax, p(%rip)
    movq $0, %rax
    movq %rax, n(%rip)
.Lwhile46:
    cmpq $0, %rax
    je .Land48
    pushq %rax
    movq $34, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Land48
    movq $1, %rax
.Land48:
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lend47
    pushq %rax
    movq $92, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land49
    movq src(%rip), %rax
    movq $1, %rax
    pushq %rax
    leaq src(%rip), %rax
    popq %rcx
    leaq (%rax,%rcx,8), %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Land49
    movq $1, %rax
.Land49:
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif50
    pushq %rax
    movq $110, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif52
    jmp .Lelse53
.Lif52:
.Lelse53:
    movq $10, %rax
    pushq %rax
    movq $116, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif54
    jmp .Lelse55
.Lif54:
.Lelse55:
    movq $9, %rax
    pushq %rax
    movq $34, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif56
    jmp .Lelse57
.Lif56:
.Lelse57:
    movq $34, %rax
    movq (%rax), %rax
    jmp .Lelse51
.Lif50:
    movq (%rax), %rax
.Lelse51:
    jmp .Lwhile46
.Lend47:
    pushq %rax
    movq $34, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif58
    leaq .LC15(%rip), %rax
    jmp .Lelse59
.Lif58:
.Lelse59:
    movq $0, %rax
    movq $1, %rax
    negq %rax
    movq %rax, tok_num(%rip)
    movq %rax, tok(%rip)
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse45
.Lif44:
.Lelse45:
    pushq %rax
    movq $39, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif60
    pushq %rax
    movq $92, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land62
    movq src(%rip), %rax
    movq $1, %rax
    pushq %rax
    leaq src(%rip), %rax
    popq %rcx
    leaq (%rax,%rcx,8), %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Land62
    movq $1, %rax
.Land62:
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif63
    pushq %rax
    movq $110, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif65
    movq $10, %rax
    movq %rax, tok_num(%rip)
    jmp .Lelse66
.Lif65:
    pushq %rax
    movq $116, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif67
    movq $9, %rax
    movq %rax, tok_num(%rip)
    jmp .Lelse68
.Lif67:
    movq %rax, tok_num(%rip)
.Lelse68:
.Lelse66:
    movq (%rax), %rax
    jmp .Lelse64
.Lif63:
    movq %rax, tok_num(%rip)
    movq (%rax), %rax
.Lelse64:
    pushq %rax
    movq $39, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif69
    leaq .LC16(%rip), %rax
    jmp .Lelse70
.Lif69:
.Lelse70:
    movq %rax, tok(%rip)
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse61
.Lif60:
.Lelse61:
    movq (%rax), %rax
    movq %rax, quote(%rip)
    movq $43, %rax
    pushq %rax
    movq $43, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    movq %rax, tok(%rip)
    movq $45, %rax
    pushq %rax
    movq $45, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    movq %rax, tok(%rip)
    movq $42, %rax
    movq %rax, tok(%rip)
    movq $47, %rax
    movq %rax, tok(%rip)
    movq $37, %rax
    movq %rax, tok(%rip)
    movq $40, %rax
    movq %rax, tok(%rip)
    movq $41, %rax
    movq %rax, tok(%rip)
    movq $123, %rax
    movq %rax, tok(%rip)
    movq $125, %rax
    movq %rax, tok(%rip)
    movq $91, %rax
    movq %rax, tok(%rip)
    movq $93, %rax
    movq %rax, tok(%rip)
    movq $59, %rax
    movq %rax, tok(%rip)
    movq $44, %rax
    movq %rax, tok(%rip)
    movq $61, %rax
    pushq %rax
    movq $61, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    movq %rax, tok(%rip)
    movq $33, %rax
    pushq %rax
    movq $61, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    movq %rax, tok(%rip)
    movq $60, %rax
    pushq %rax
    movq $61, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    movq %rax, tok(%rip)
    movq $62, %rax
    pushq %rax
    movq $61, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    movq %rax, tok(%rip)
    movq $38, %rax
    pushq %rax
    movq $38, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    movq %rax, tok(%rip)
    movq $124, %rax
    pushq %rax
    movq $124, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    movq %rax, tok(%rip)
    movq default@GOTPCREL(%rip), %rax
    leaq .LC17(%rip), %rax
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl expect
expect:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    pushq %rax
    movq -8(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif71
    leaq .LC18(%rip), %rax
    jmp .Lelse72
.Lif71:
.Lelse72:
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl emit_address
emit_address:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    movq %rax, -16(%rbp)
    cmpq $0, %rax
    je .Lif73
    leaq .LC19(%rip), %rax
    pushq %rax
    movq -16(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    subq %rcx, %rax
    pushq %rax
    movq %rax, %rcx
    popq %rax
    subq %rcx, %rax
    pushq %rax
    movq size@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    jmp .Lelse74
.Lif73:
.Lelse74:
    movq %rax, -16(%rbp)
    cmpq $0, %rax
    je .Lif75
    leaq .LC20(%rip), %rax
    jmp .Lelse76
.Lif75:
.Lelse76:
    leaq .LC21(%rip), %rax
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl peek_is
peek_is:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    movq %rax, -16(%rbp)
    movq %rax, -24(%rbp)
    pushq %rax
    movq -8(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif77
    movq %rax, src(%rip)
    movq %rax, tok(%rip)
    movq $1, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse78
.Lif77:
.Lelse78:
    movq %rax, src(%rip)
    movq %rax, tok(%rip)
    movq $0, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_primary
parse_primary:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    pushq %rax
    movq T_NUMBER@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif79
    leaq .LC22(%rip), %rax
    jmp .Lelse80
.Lif79:
    pushq %rax
    movq T_CHARLIT@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif81
    leaq .LC23(%rip), %rax
    jmp .Lelse82
.Lif81:
    pushq %rax
    movq T_STRING@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif83
    movq %rax, -32(%rbp)
    leaq .LC24(%rip), %rax
    jmp .Lelse84
.Lif83:
    pushq %rax
    movq T_NAME@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif85
    pushq %rax
    movq T_LPAREN@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif87
    movq $0, %rax
    movq %rax, -24(%rbp)
    pushq %rax
    movq T_RPAREN@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif89
.Lfor91:
    cmpq $0, %rax
    je .Lend92
.Lstep93:
    jmp .Lfor91
.Lend92:
    leaq .LC25(%rip), %rax
    pushq %rax
    movq T_COMMA@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif94
    jmp .Lelse95
.Lif94:
.Lelse95:
    jmp .Lelse90
.Lif89:
.Lelse90:
    jmp .Lelse88
.Lif87:
.Lelse88:
    pushq %rax
    movq $6, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif96
    leaq .LC26(%rip), %rax
    jmp .Lelse97
.Lif96:
.Lelse97:
    pushq %rax
    movq $6, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setge %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif98
    leaq .LC27(%rip), %rax
    jmp .Lelse99
.Lif98:
.Lelse99:
    pushq %rax
    movq $5, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setge %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif100
    leaq .LC28(%rip), %rax
    jmp .Lelse101
.Lif100:
.Lelse101:
    pushq %rax
    movq $4, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setge %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif102
    leaq .LC29(%rip), %rax
    jmp .Lelse103
.Lif102:
.Lelse103:
    pushq %rax
    movq $3, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setge %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif104
    leaq .LC30(%rip), %rax
    jmp .Lelse105
.Lif104:
.Lelse105:
    pushq %rax
    movq $2, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setge %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif106
    leaq .LC31(%rip), %rax
    jmp .Lelse107
.Lif106:
.Lelse107:
    pushq %rax
    movq $1, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setge %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif108
    leaq .LC32(%rip), %rax
    jmp .Lelse109
.Lif108:
.Lelse109:
    leaq .LC33(%rip), %rax
    leaq .LC34(%rip), %rax
    jmp .Lelse86
.Lif85:
    movq %rax, -16(%rbp)
    cmpq $0, %rax
    je .Lif110
    leaq .LC35(%rip), %rax
    pushq %rax
    movq -16(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    subq %rcx, %rax
    pushq %rax
    movq %rax, %rcx
    popq %rax
    subq %rcx, %rax
    pushq %rax
    movq size@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    jmp .Lelse111
.Lif110:
    movq %rax, -16(%rbp)
    cmpq $0, %rax
    je .Lif112
    leaq .LC36(%rip), %rax
    jmp .Lelse113
.Lif112:
.Lelse113:
    leaq .LC37(%rip), %rax
.Lelse111:
.Lwhile114:
    pushq %rax
    movq T_LBRACKET@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend115
    leaq .LC38(%rip), %rax
    leaq .LC39(%rip), %rax
    leaq .LC40(%rip), %rax
    pushq %rax
    movq size@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    pushq %rax
    movq $8, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setge %al
    movzbq %al, %rax
    negq %rax
    movq $8, %rax
    pushq %rax
    movq size@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    leaq .LC41(%rip), %rax
    jmp .Lwhile114
.Lend115:
.Lelse86:
.Lelse84:
.Lelse82:
.Lelse80:
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_unary
parse_unary:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_multiplicative
parse_multiplicative:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
.Lwhile116:
    pushq %rax
    movq T_STAR@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend117
    pushq %rax
    movq T_SLASH@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    jmp .Lwhile116
.Lend117:
    pushq %rax
    movq T_PERCENT@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq %rax, op(%rip)
    leaq .LC58(%rip), %rax
    leaq .LC59(%rip), %rax
    leaq .LC60(%rip), %rax
    pushq %rax
    movq T_STAR@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif118
    leaq .LC61(%rip), %rax
    jmp .Lelse119
.Lif118:
    leaq .LC62(%rip), %rax
    leaq .LC63(%rip), %rax
    pushq %rax
    movq T_PERCENT@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif120
    leaq .LC64(%rip), %rax
    jmp .Lelse121
.Lif120:
.Lelse121:
.Lelse119:
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_additive
parse_additive:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
.Lwhile122:
    pushq %rax
    movq T_PLUS@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend123
    pushq %rax
    movq T_MINUS@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    jmp .Lwhile122
.Lend123:
    movq %rax, op(%rip)
    leaq .LC65(%rip), %rax
    leaq .LC66(%rip), %rax
    leaq .LC67(%rip), %rax
    leaq .LC68(%rip), %rax
    pushq %rax
    movq T_PLUS@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    leaq .LC69(%rip), %rax
    leaq .LC70(%rip), %rax
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_comparison
parse_comparison:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
.Lwhile124:
    pushq %rax
    movq T_LT@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend125
    pushq %rax
    movq T_LE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    jmp .Lwhile124
.Lend125:
    pushq %rax
    movq T_GT@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    pushq %rax
    movq T_GE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq %rax, op(%rip)
    leaq .LC71(%rip), %rax
    leaq .LC72(%rip), %rax
    leaq .LC73(%rip), %rax
    leaq .LC74(%rip), %rax
    pushq %rax
    movq T_LT@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif126
    leaq .LC75(%rip), %rax
    jmp .Lelse127
.Lif126:
.Lelse127:
    pushq %rax
    movq T_LE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif128
    leaq .LC76(%rip), %rax
    jmp .Lelse129
.Lif128:
.Lelse129:
    pushq %rax
    movq T_GT@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif130
    leaq .LC77(%rip), %rax
    jmp .Lelse131
.Lif130:
.Lelse131:
    pushq %rax
    movq T_GE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif132
    leaq .LC78(%rip), %rax
    jmp .Lelse133
.Lif132:
.Lelse133:
    leaq .LC79(%rip), %rax
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_equality
parse_equality:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
.Lwhile134:
    pushq %rax
    movq T_EQEQ@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend135
    pushq %rax
    movq T_NE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    jmp .Lwhile134
.Lend135:
    movq %rax, op(%rip)
    leaq .LC80(%rip), %rax
    leaq .LC81(%rip), %rax
    leaq .LC82(%rip), %rax
    leaq .LC83(%rip), %rax
    leaq .LC84(%rip), %rax
    pushq %rax
    movq T_EQEQ@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    leaq .LC85(%rip), %rax
    leaq .LC86(%rip), %rax
    leaq .LC87(%rip), %rax
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_and
parse_and:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    movq (%rax), %rax
    pushq %rax
    movq T_ANDAND@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif136
    leaq .LC88(%rip), %rax
    movq %rax, false_label(%rip)
    leaq .LC89(%rip), %rax
    leaq .LC90(%rip), %rax
.Lwhile138:
    pushq %rax
    movq T_ANDAND@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend139
    leaq .LC91(%rip), %rax
    leaq .LC92(%rip), %rax
    jmp .Lwhile138
.Lend139:
    leaq .LC93(%rip), %rax
    leaq .LC94(%rip), %rax
    leaq .LC95(%rip), %rax
    jmp .Lelse137
.Lif136:
.Lelse137:
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_expression
parse_expression:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    pushq %rax
    movq T_NAME@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif140
    movq %rax, -16(%rbp)
    pushq %rax
    movq T_ASSIGN@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif142
    movq %rax, -24(%rbp)
    cmpq $0, %rax
    je .Lif144
    leaq .LC96(%rip), %rax
    pushq %rax
    movq -24(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    subq %rcx, %rax
    pushq %rax
    movq %rax, %rcx
    popq %rax
    subq %rcx, %rax
    pushq %rax
    movq size@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    jmp .Lelse145
.Lif144:
.Lelse145:
    movq %rax, -24(%rbp)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif146
    leaq .LC97(%rip), %rax
    jmp .Lelse147
.Lif146:
.Lelse147:
    leaq .LC98(%rip), %rax
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse143
.Lif142:
.Lelse143:
    movq %rax, src(%rip)
    jmp .Lelse141
.Lif140:
.Lelse141:
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_statement
parse_statement:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    pushq %rax
    movq T_LBRACE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif148
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse149
.Lif148:
.Lelse149:
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif150
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse151
.Lif150:
.Lelse151:
    pushq %rax
    movq T_INT@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif152
    pushq %rax
    movq T_CHAR@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    jmp .Lelse153
.Lif152:
.Lelse153:
    pushq %rax
    movq T_VOID@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    pushq %rax
    movq T_NAME@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land154
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land154
    movq $1, %rax
.Land154:
    movzbq %al, %rax
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
.Lwhile155:
    pushq %rax
    movq T_STAR@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend156
    jmp .Lwhile155
.Lend156:
    pushq %rax
    movq T_NAME@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif157
    leaq .LC103(%rip), %rax
    jmp .Lelse158
.Lif157:
.Lelse158:
    pushq %rax
    movq T_LBRACKET@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif159
    jmp .Lelse160
.Lif159:
.Lelse160:
    pushq %rax
    movq VAR_MAX@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setge %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif161
    leaq .LC104(%rip), %rax
    jmp .Lelse162
.Lif161:
.Lelse162:
    pushq %rax
    movq %rax, %rcx
    popq %rax
    addq %rcx, %rax
    movq $8, %rax
    leaq locals(%rip), %rax
    movq %rax, -40(%rbp)
    pushq %rax
    movq name@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    pushq %rax
    movq size@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    pushq %rax
    movq global@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    movq $0, %rax
    pushq %rax
    movq T_ASSIGN@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif163
    leaq .LC105(%rip), %rax
    pushq %rax
    movq -40(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    subq %rcx, %rax
    pushq %rax
    movq %rax, %rcx
    popq %rax
    subq %rcx, %rax
    pushq %rax
    movq size@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    jmp .Lelse164
.Lif163:
.Lelse164:
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    pushq %rax
    movq T_RETURN@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif165
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif167
    jmp .Lelse168
.Lif167:
    leaq .LC106(%rip), %rax
.Lelse168:
    leaq .LC107(%rip), %rax
    leaq .LC108(%rip), %rax
    leaq .LC109(%rip), %rax
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse166
.Lif165:
.Lelse166:
    pushq %rax
    movq T_IF@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif169
    leaq .LC110(%rip), %rax
    movq %rax, -16(%rbp)
    leaq .LC111(%rip), %rax
    movq %rax, -24(%rbp)
    leaq .LC112(%rip), %rax
    leaq .LC113(%rip), %rax
    leaq .LC114(%rip), %rax
    leaq .LC115(%rip), %rax
    pushq %rax
    movq T_ELSE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif171
    jmp .Lelse172
.Lif171:
.Lelse172:
    leaq .LC116(%rip), %rax
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse170
.Lif169:
.Lelse170:
    pushq %rax
    movq T_WHILE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif173
    leaq .LC117(%rip), %rax
    movq %rax, -16(%rbp)
    leaq .LC118(%rip), %rax
    movq %rax, -24(%rbp)
    leaq .LC119(%rip), %rax
    leaq .LC120(%rip), %rax
    leaq .LC121(%rip), %rax
    leaq .LC122(%rip), %rax
    leaq .LC123(%rip), %rax
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse174
.Lif173:
.Lelse174:
    pushq %rax
    movq T_FOR@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif175
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif177
    jmp .Lelse178
.Lif177:
.Lelse178:
    leaq .LC124(%rip), %rax
    movq %rax, -16(%rbp)
    leaq .LC125(%rip), %rax
    movq %rax, -24(%rbp)
    leaq .LC126(%rip), %rax
    movq %rax, -32(%rbp)
    leaq .LC127(%rip), %rax
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif179
    jmp .Lelse180
.Lif179:
.Lelse180:
    leaq .LC128(%rip), %rax
    leaq .LC129(%rip), %rax
    leaq .LC130(%rip), %rax
    pushq %rax
    movq T_RPAREN@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif181
    jmp .Lelse182
.Lif181:
.Lelse182:
    leaq .LC131(%rip), %rax
    leaq .LC132(%rip), %rax
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse176
.Lif175:
.Lelse176:
    pushq %rax
    movq T_BREAK@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif183
    pushq %rax
    movq $0, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif185
    leaq .LC133(%rip), %rax
    jmp .Lelse186
.Lif185:
.Lelse186:
    movq $1, %rax
    negq %rax
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse184
.Lif183:
.Lelse184:
    pushq %rax
    movq T_CONTINUE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif187
    pushq %rax
    movq $0, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif189
    leaq .LC134(%rip), %rax
    jmp .Lelse190
.Lif189:
.Lelse190:
    movq $1, %rax
    negq %rax
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse188
.Lif187:
.Lelse188:
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_block
parse_block:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
.Lwhile191:
    pushq %rax
    movq T_RBRACE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend192
    jmp .Lwhile191
.Lend192:
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_type
parse_type:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    pushq %rax
    movq T_INT@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    pushq %rax
    movq T_CHAR@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    pushq %rax
    movq T_VOID@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    pushq %rax
    movq T_NAME@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
.Lwhile193:
    pushq %rax
    movq T_STAR@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend194
    jmp .Lwhile193
.Lend194:
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl parse_function
parse_function:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    movq $0, %rax
    movq %rax, -16(%rbp)
    leaq .LC135(%rip), %rax
    leaq .LC136(%rip), %rax
    leaq .LC137(%rip), %rax
    leaq .LC138(%rip), %rax
    leaq .LC139(%rip), %rax
    leaq .LC140(%rip), %rax
    movq %rax, -56(%rbp)
    movq %rax, -64(%rbp)
.Lwhile195:
    pushq %rax
    movq T_EOF@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land197
    movq tok(%rip), %rax
    pushq %rax
    movq T_LBRACE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land197
    movq $1, %rax
.Land197:
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend196
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif198
    jmp .Lend196
    jmp .Lelse199
.Lif198:
.Lelse199:
    jmp .Lwhile195
.Lend196:
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif200
    movq %rax, src(%rip)
    movq %rax, tok(%rip)
    movq $0, %rax
    movq %rax, -24(%rbp)
.Lfor202:
    pushq %rax
    movq emitted_count(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setl %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend203
.Lstep204:
    jmp .Lfor202
.Lend203:
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif205
    jmp .Lelse206
.Lif205:
.Lelse206:
    pushq %rax
    movq T_LBRACE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif207
    movq $1, %rax
    movq %rax, -80(%rbp)
.Lwhile209:
    pushq %rax
    movq $0, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land211
    movq tok(%rip), %rax
    pushq %rax
    movq T_EOF@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land211
    movq $1, %rax
.Land211:
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend210
    pushq %rax
    movq T_LBRACE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif212
    jmp .Lelse213
.Lif212:
.Lelse213:
    pushq %rax
    movq T_RBRACE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif214
    jmp .Lelse215
.Lif214:
.Lelse215:
    jmp .Lwhile209
.Lend210:
    jmp .Lelse208
.Lif207:
.Lelse208:
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
.Lwhile216:
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land218
    movq tok(%rip), %rax
    pushq %rax
    movq T_EOF@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land218
    movq $1, %rax
.Land218:
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend217
    jmp .Lwhile216
.Lend217:
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif219
    jmp .Lelse220
.Lif219:
.Lelse220:
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse201
.Lif200:
.Lelse201:
    movq %rax, src(%rip)
    movq %rax, tok(%rip)
    movq $0, %rax
    movq %rax, local_count(%rip)
    movq $0, %rax
    movq %rax, local_offset(%rip)
    leaq .LC141(%rip), %rax
    leaq .LC142(%rip), %rax
    leaq .LC143(%rip), %rax
    leaq .LC144(%rip), %rax
    leaq .LC145(%rip), %rax
    leaq .LC146(%rip), %rax
    pushq %rax
    movq T_RPAREN@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif221
.Lfor223:
    cmpq $0, %rax
    je .Lend224
.Lstep225:
    jmp .Lfor223
.Lend224:
    pushq %rax
    movq T_NAME@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif226
    leaq .LC147(%rip), %rax
    jmp .Lelse227
.Lif226:
.Lelse227:
    pushq %rax
    movq %rax, %rcx
    popq %rax
    addq %rcx, %rax
    movq $8, %rax
    leaq locals(%rip), %rax
    movq %rax, -48(%rbp)
    pushq %rax
    movq -32(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    pushq %rax
    movq size@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    pushq %rax
    movq global@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    movq $0, %rax
    pushq %rax
    movq $6, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setl %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif228
    leaq .LC148(%rip), %rax
    jmp .Lelse229
.Lif228:
.Lelse229:
    pushq %rax
    movq size@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    negq %rax
    pushq %rax
    movq T_COMMA@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif230
    jmp .Lelse231
.Lif230:
.Lelse231:
    jmp .Lelse222
.Lif221:
.Lelse222:
    movq %rbp, %rsp
    popq %rbp
    ret
.text
.globl main
main:
    pushq %rbp
    movq %rsp, %rbp
    subq $1024, %rsp
    movq %rdi, -8(%rbp)
    movq %rsi, -16(%rbp)
    pushq %rax
    movq $2, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif232
    movq $1, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    jmp .Lelse233
.Lif232:
.Lelse233:
    movq %rax, -24(%rbp)
    leaq .LC156(%rip), %rax
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif234
    leaq .LC157(%rip), %rax
    jmp .Lelse235
.Lif234:
.Lelse235:
    cmpq $0, %rax
    je .Lif236
    jmp .Lelse237
.Lif236:
.Lelse237:
    pushq %rax
    movq $0, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    leaq .LC158(%rip), %rax
    movq %rax, -32(%rbp)
    pushq %rax
    movq $0, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setl %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif238
    leaq .LC159(%rip), %rax
    jmp .Lelse239
.Lif238:
.Lelse239:
    pushq %rax
    movq $1, %rax
    movq %rax, %rcx
    popq %rax
    addq %rcx, %rax
    movq %rax, src(%rip)
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif240
    leaq .LC160(%rip), %rax
    jmp .Lelse241
.Lif240:
.Lelse241:
    movq %rax, source_start(%rip)
    cmpq $0, %rax
    je .Lif242
    jmp .Lelse243
.Lif242:
.Lelse243:
    pushq %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    leaq .LC161(%rip), %rax
    movq $0, %rax
.Lwhile244:
    pushq %rax
    movq T_EOF@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend245
    pushq %rax
    movq T_INT@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif246
    pushq %rax
    movq T_CHAR@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    jmp .Lelse247
.Lif246:
.Lelse247:
    pushq %rax
    movq T_VOID@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    pushq %rax
    movq T_NAME@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif248
    leaq .LC162(%rip), %rax
    jmp .Lelse249
.Lif248:
.Lelse249:
    pushq %rax
    movq T_LPAREN@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif250
    jmp .Lelse251
.Lif250:
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif252
    jmp .Lelse253
.Lif252:
.Lelse253:
    jmp .Lwhile244
    pushq %rax
    movq VAR_MAX@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setge %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif254
    leaq .LC164(%rip), %rax
    jmp .Lelse255
.Lif254:
.Lelse255:
    leaq globals(%rip), %rax
    movq %rax, -48(%rbp)
    pushq %rax
    movq -40(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    pushq %rax
    movq -32(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    movq $8, %rax
    pushq %rax
    movq global@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    movq $1, %rax
    pushq %rax
    movq T_LBRACKET@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif256
    pushq %rax
    movq -32(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setg %al
    movzbq %al, %rax
    negq %rax
    movq $8, %rax
    movq (%rax), %rax
    jmp .Lelse257
.Lif256:
.Lelse257:
.Lelse251:
    pushq %rax
    movq T_NAME@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif258
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif260
    jmp .Lelse261
.Lif260:
.Lelse261:
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
.Lwhile262:
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land264
    movq tok(%rip), %rax
    pushq %rax
    movq T_EOF@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land264
    movq $1, %rax
.Land264:
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend263
    jmp .Lwhile262
.Lend263:
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif265
    jmp .Lelse266
.Lif265:
.Lelse266:
    jmp .Lwhile244
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif267
    jmp .Lelse268
.Lif267:
.Lelse268:
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    sete %al
    movzbq %al, %rax
    movq $0, %rax
    movq %rax, -64(%rbp)
.Lwhile269:
    pushq %rax
    movq T_EOF@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setne %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend270
    pushq %rax
    movq T_LBRACE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif271
    jmp .Lelse272
.Lif271:
.Lelse272:
    pushq %rax
    movq T_RBRACE@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif273
    jmp .Lelse274
.Lif273:
.Lelse274:
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land275
    movq -64(%rbp), %rax
    pushq %rax
    movq $0, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Land275
    movq $1, %rax
.Land275:
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif276
    jmp .Lend270
    jmp .Lelse277
.Lif276:
.Lelse277:
    jmp .Lwhile269
.Lend270:
    pushq %rax
    movq T_SEMI@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif278
    jmp .Lelse279
.Lif278:
.Lelse279:
    jmp .Lwhile244
    pushq %rax
    movq T_LPAREN@GOTPCREL(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lif280
    jmp .Lelse281
.Lif280:
    leaq .LC170(%rip), %rax
.Lelse281:
    jmp .Lelse259
.Lif258:
.Lelse259:
    jmp .Lwhile244
.Lend245:
    leaq .LC171(%rip), %rax
    movq $0, %rax
    movq %rax, -56(%rbp)
.Lfor282:
    pushq %rax
    movq global_count(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setl %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend283
.Lstep284:
    jmp .Lfor282
.Lend283:
    leaq .LC172(%rip), %rax
    leaq .LC173(%rip), %rax
    movq $0, %rax
    movq %rax, -56(%rbp)
.Lfor285:
    pushq %rax
    movq string_count(%rip), %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    setl %al
    movzbq %al, %rax
    cmpq $0, %rax
    je .Lend286
.Lstep287:
    jmp .Lfor285
.Lend286:
    movq %rax, -72(%rbp)
    leaq .LC174(%rip), %rax
.Lwhile288:
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lend289
    pushq %rax
    movq $10, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif290
    leaq .LC175(%rip), %rax
    jmp .Lelse291
.Lif290:
    pushq %rax
    movq $9, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif292
    leaq .LC176(%rip), %rax
    jmp .Lelse293
.Lif292:
    pushq %rax
    movq $34, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    cmpq $0, %rax
    je .Lif294
    pushq %rax
    movq $92, %rax
    movq %rax, %rcx
    popq %rax
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq (%rax), %rax
    jmp .Lelse295
.Lif294:
.Lelse295:
.Lelse293:
.Lelse291:
    leaq .LC177(%rip), %rax
    pushq %rax
    movq -72(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    imulq %rcx, %rax
    leaq .LC178(%rip), %rax
    pushq %rax
    movq -72(%rbp), %rax
    movq %rax, %rcx
    popq %rax
    imulq %rcx, %rax
    jmp .Lwhile288
.Lend289:
    leaq .LC179(%rip), %rax
    movq $0, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
    movq %rbp, %rsp
    popq %rbp
    ret
.section .bss
.comm src,8,8
.comm source_start,8,8
.comm tok_start,8,8
.comm tok,8,8
.comm tok_name,0,8
.comm global_count,8,8
.comm local_count,8,8
.comm local_offset,8,8
.comm string_count,8,8
.comm strings,0,8
.comm emitted_names,2048,8
.comm emitted_count,8,8
.comm break_labels,512,8
.comm continue_labels,512,8
.comm loop_depth,8,8
.comm label_count,8,8
.section .rodata
.LC0:
    .string "out of memory"
.LC1:
    .string ".L%s%d"
.LC2:
    .string "unterminated comment"
.LC3:
    .string "unterminated comment"
.LC4:
    .string "int"
.LC5:
    .string "char"
.LC6:
    .string "void"
.LC7:
    .string "return"
.LC8:
    .string "if"
.LC9:
    .string "else"
.LC10:
    .string "while"
.LC11:
    .string "for"
.LC12:
    .string "break"
.LC13:
    .string "continue"
.LC14:
    .string "sizeof"
.LC15:
    .string "unterminated string"
.LC16:
    .string "unterminated character literal"
.LC17:
    .string "unknown character"
.LC18:
    .string "unexpected token"
.LC19:
    .string "    leaq %d(%%rbp), %%rax\n"
.LC20:
    .string "    leaq %s(%%rip), %%rax\n"
.LC21:
    .string "    leaq %s(%%rip), %%rax\n"
.LC22:
    .string "    movq $%ld, %%rax\n"
.LC23:
    .string "    movq $%ld, %%rax\n"
.LC24:
    .string "    leaq .LC%d(%%rip), %%rax\n"
.LC25:
    .string "    pushq %%rax\n"
.LC26:
    .string "too many function arguments"
.LC27:
    .string "    popq %%r9\n"
.LC28:
    .string "    popq %%r8\n"
.LC29:
    .string "    popq %%rcx\n"
.LC30:
    .string "    popq %%rdx\n"
.LC31:
    .string "    popq %%rsi\n"
.LC32:
    .string "    popq %%rdi\n"
.LC33:
    .string "    movl $0, %%eax\n"
.LC34:
    .string "    call %s@PLT\n"
.LC35:
    .string "    movq %d(%%rbp), %%rax\n"
.LC36:
    .string "    movq %s(%%rip), %%rax\n"
.LC37:
    .string "    movq %s@GOTPCREL(%%rip), %%rax\n"
.LC38:
    .string "    pushq %%rax\n"
.LC39:
    .string "    popq %%rcx\n"
.LC40:
    .string "    leaq (%%rax,%%rcx,%d), %%rax\n"
.LC41:
    .string "    movq (%%rax), %%rax\n"
.LC42:
    .string "address-of requires name"
.LC43:
    .string "address-of requires name"
.LC44:
    .string "    movq (%%rax), %%rax\n"
.LC45:
    .string "    movq (%%rax), %%rax\n"
.LC46:
    .string "    cmpq $0, %%rax\n"
.LC47:
    .string "    cmpq $0, %%rax\n"
.LC48:
    .string "    sete %%al\n"
.LC49:
    .string "    sete %%al\n"
.LC50:
    .string "    movzbq %%al, %%rax\n"
.LC51:
    .string "    movzbq %%al, %%rax\n"
.LC52:
    .string "    negq %%rax\n"
.LC53:
    .string "    negq %%rax\n"
.LC54:
    .string "    movq $8, %%rax\n"
.LC55:
    .string "    movq $8, %%rax\n"
.LC56:
    .string "expected expression"
.LC57:
    .string "expected expression"
.LC58:
    .string "    pushq %%rax\n"
.LC59:
    .string "    movq %%rax, %%rcx\n"
.LC60:
    .string "    popq %%rax\n"
.LC61:
    .string "    imulq %%rcx, %%rax\n"
.LC62:
    .string "    cqto\n"
.LC63:
    .string "    idivq %%rcx\n"
.LC64:
    .string "    movq %%rdx, %%rax\n"
.LC65:
    .string "    pushq %%rax\n"
.LC66:
    .string "    movq %%rax, %%rcx\n"
.LC67:
    .string "    popq %%rax\n"
.LC68:
    .string "    %s %%rcx, %%rax\n"
.LC69:
    .string "addq"
.LC70:
    .string "subq"
.LC71:
    .string "    pushq %%rax\n"
.LC72:
    .string "    movq %%rax, %%rcx\n"
.LC73:
    .string "    popq %%rax\n"
.LC74:
    .string "    cmpq %%rcx, %%rax\n"
.LC75:
    .string "    setl %%al\n"
.LC76:
    .string "    setle %%al\n"
.LC77:
    .string "    setg %%al\n"
.LC78:
    .string "    setge %%al\n"
.LC79:
    .string "    movzbq %%al, %%rax\n"
.LC80:
    .string "    pushq %%rax\n"
.LC81:
    .string "    movq %%rax, %%rcx\n"
.LC82:
    .string "    popq %%rax\n"
.LC83:
    .string "    cmpq %%rcx, %%rax\n"
.LC84:
    .string "    %s %%al\n"
.LC85:
    .string "sete"
.LC86:
    .string "setne"
.LC87:
    .string "    movzbq %%al, %%rax\n"
.LC88:
    .string "and"
.LC89:
    .string "    cmpq $0, %%rax\n"
.LC90:
    .string "    je %s\n"
.LC91:
    .string "    cmpq $0, %%rax\n"
.LC92:
    .string "    je %s\n"
.LC93:
    .string "    movq $1, %%rax\n"
.LC94:
    .string "%s:\n"
.LC95:
    .string "    movzbq %%al, %%rax\n"
.LC96:
    .string "    movq %%rax, %d(%%rbp)\n"
.LC97:
    .string "unknown identifier"
.LC98:
    .string "    movq %%rax, %s(%%rip)\n"
.LC99:
    .string "long"
.LC100:
    .string "FILE"
.LC101:
    .string "Var"
.LC102:
    .string "size_t"
.LC103:
    .string "expected variable name"
.LC104:
    .string "too many local variables"
.LC105:
    .string "    movq %%rax, %d(%%rbp)\n"
.LC106:
    .string "    xorq %%rax, %%rax\n"
.LC107:
    .string "    movq %%rbp, %%rsp\n"
.LC108:
    .string "    popq %%rbp\n"
.LC109:
    .string "    ret\n"
.LC110:
    .string "if"
.LC111:
    .string "else"
.LC112:
    .string "    cmpq $0, %%rax\n"
.LC113:
    .string "    je %s\n"
.LC114:
    .string "    jmp %s\n"
.LC115:
    .string "%s:\n"
.LC116:
    .string "%s:\n"
.LC117:
    .string "while"
.LC118:
    .string "end"
.LC119:
    .string "%s:\n"
.LC120:
    .string "    cmpq $0, %%rax\n"
.LC121:
    .string "    je %s\n"
.LC122:
    .string "    jmp %s\n"
.LC123:
    .string "%s:\n"
.LC124:
    .string "for"
.LC125:
    .string "end"
.LC126:
    .string "step"
.LC127:
    .string "%s:\n"
.LC128:
    .string "    cmpq $0, %%rax\n"
.LC129:
    .string "    je %s\n"
.LC130:
    .string "%s:\n"
.LC131:
    .string "    jmp %s\n"
.LC132:
    .string "%s:\n"
.LC133:
    .string "    jmp %s\n"
.LC134:
    .string "    jmp %s\n"
.LC135:
    .string "di"
.LC136:
    .string "si"
.LC137:
    .string "dx"
.LC138:
    .string "cx"
.LC139:
    .string "8"
.LC140:
    .string "9"
.LC141:
    .string ".text\n"
.LC142:
    .string ".globl %s\n"
.LC143:
    .string "%s:\n"
.LC144:
    .string "    pushq %%rbp\n"
.LC145:
    .string "    movq %%rsp, %%rbp\n"
.LC146:
    .string "    subq $1024, %%rsp\n"
.LC147:
    .string "expected parameter name"
.LC148:
    .string "    movq %%r%s, %d(%%rbp)\n"
.LC149:
    .string "    movq %%rbp, %%rsp\n"
.LC150:
    .string "    movq %%rbp, %%rsp\n"
.LC151:
    .string "    popq %%rbp\n"
.LC152:
    .string "    popq %%rbp\n"
.LC153:
    .string "    ret\n"
.LC154:
    .string "    ret\n"
.LC155:
    .string "Usage: tinycc <source.c>\n"
.LC156:
    .string "rb"
.LC157:
    .string "cannot open source file"
.LC158:
    .string "cannot seek source file"
.LC159:
    .string "cannot determine source size"
.LC160:
    .string "out of memory"
.LC161:
    .string "cannot read source file"
.LC162:
    .string "expected declaration name"
.LC163:
    .string "char"
.LC164:
    .string "too many global variables"
.LC165:
    .string "Var"
.LC166:
    .string "long"
.LC167:
    .string "enum"
.LC168:
    .string "typedef"
.LC169:
    .string "struct"
.LC170:
    .string "unexpected top-level name"
.LC171:
    .string ".section .bss\n"
.LC172:
    .string ".comm %s,%d,8\n"
.LC173:
    .string ".section .rodata\n"
.LC174:
    .string ".LC%d:\n    .string \""
.LC175:
    .string "\\n"
.LC176:
    .string "\\t"
.LC177:
    .string "\\%c"
.LC178:
    .string "%c"
.LC179:
    .string "\"\n"
