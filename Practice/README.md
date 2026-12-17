# Assembly practice

## Register and memory drills

| File | What to inspect |
| --- | --- |
| [t1.asm](t1.asm) | The repeated-addition total in `AX` before the exit sequence |
| [t2.asm](t2.asm) | Label addresses, byte loads, and word loads into `AX` |
| [t3.asm](t3.asm) | Separate byte and word subtotals before writing `sum` |
| [t4.asm](t4.asm) | The memory declarations and the mixed-width addition sequence |

## Lab 3 practice

These files mirror [the numbered Lab 3 solutions](../Manuals/SOL.Manual03/).

| Exercise | Main idea |
| --- | --- |
| [Q1](P1/Q1_absolute_difference.asm) | Compare signed words to select the subtraction order |
| [Q2](P1/Q2_smallest_of_three.asm) | Track the unsigned minimum across three words |
| [Q3](P1/Q3_temperature_classification.asm) | Test a value against ordered temperature bounds |
| [Q4](P1/Q4_compare_and_jump.asm) | Choose an increment or decrement with a signed comparison |
| [Q5](P1/Q5_loop_table.asm) | Populate a multiplication table using a loop |
| [Q6](P1/Q6_bubble_sort_ascending.asm) | Sort adjacent words in ascending order |
| [Q7](P1/Q7_selection_sort_descending.asm) | Study the descending selection sort draft |
| [Q8](P1/Q8_fibonacci_sum.asm) | Sum array values found in a Fibonacci lookup table |

Q7 uses effective addresses that NASM rejects in 16-bit mode. For a practice exercise that assembles, begin with Q1 or Q6. See the [root quick start](../README.md#assemble-an-exercise) for build commands.
