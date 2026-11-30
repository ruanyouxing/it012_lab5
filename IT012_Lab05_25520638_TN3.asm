.data
reading: .word 920, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"
.text
.globl main
main:
  li   $s0, 111         # hai gia tri dung de kiem tra
  li   $s2, 222
  la   $a0, reading
  li   $a1, 12
  jal  year_report
  add  $t0, $v0, $zero  # tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall
year_report:
  addi $sp, $sp, -24
  sw   $ra, 20($sp)
  sw   $s0, 16($sp)
  sw   $s1, 12($sp)
  sw   $s2, 8($sp)
  sw   $s3, 4($sp)
  sw   $s4, 0($sp)

  move $s0, $a0
  move $s1, $a1
  li   $s2, 0
  li   $s3, 0

Loop:
  beq  $s2, $s1, Done

  sll  $t0, $s2, 2
  add  $t0, $s0, $t0
  lw   $a0, 0($t0)
  lw   $a1, 4($t0)
  jal  usage

  move $s4, $v0
  add  $s3, $s3, $s4

  move $a0, $s4
  jal  tier

  addi $a0, $s2, 1
  move $a1, $s4
  move $a2, $v0
  jal  print_line

  addi $s2, $s2, 1
  j    Loop

Done:
  move $v0, $s3

  lw   $s4, 0($sp)
  lw   $s3, 4($sp)
  lw   $s2, 8($sp)
  lw   $s1, 12($sp)
  lw   $s0, 16($sp)
  lw   $ra, 20($sp)
  addi $sp, $sp, 24 
  jr   $ra
usage:
  sub  $v0, $a1, $a0
  jr   $ra
tier:
  slti $t0, $a0, 101
  bne $t0, $zero, bac1

  slti $t0, $a0, 151
  bne $t0, $zero, bac2

  slti $t0, $a0, 201
  bne $t0, $zero, bac3

  li $v0, 4
  jr   $ra
bac1:
  li $v0, 1
  jr $ra
bac2:
  li $v0, 2
  jr $ra
bac3:
  li $v0, 3
  jr   $ra

print_line:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  li   $v0, 1
  add  $a0, $a2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  jr   $ra

