# Assignment 1 – Numeric Inspector

## Description
This assignment demonstrates how to work with numeric data and memory using NASM Assembly language.

## Technologies Used
- NASM Assembly
- SASM IDE

## Project Structure
- `src/numeric_inspector.asm` – source code.
- `docs/screenshots/` – screenshots of program execution.

## Program Features
- Data declarations
- Numeric data types
- Arithmetic operations
- Signed integers
- Memory representation
## Report Requirements
- Part A.
In this assignment we learn how to work with numeric data and memory in NASM Assembly language, and the purpose of the NDI is to undertand the numerix data types, how they stored in memory and how processor work with them. We learn how to create variables, reserve memory, perform arithmetic operations and load values into register. Summarazing the implemented functionality: crerating variables using db,dw,dd and dq; Reserved memory using .bss section; Loaded numeric values from memory to register and vice versa; performing addtion, subtraction, multiplication, division and calculated both the quotient and remainder of division; Performed signed arithmetic with negative numbers.

- Part B.
We learn how to work with the development environment using NASM (Netwide Assembler) and the x86-64 architecture. The program consists of three main sections: .data, where we create variables and give them initial values; .bss, where we reserve memory without specific initial values; and .text, where we write the main program instructions. The program starts from the main label, which is declared using global main. We use registers to temporarily store and process data, while memory is used to store variables and calculation results. For example, RAX is mainly used for arithmetic operations, RDX is used during division, and R8, R9 and R10 are used to store numbers and intermediate values. RBP and RSP are used to manage the stack. At the end, we use xor rax, rax to set the return value to zero and ret to finish the program.

- Part C.
This program uses four data types: db, dw, dd, and dq, which reserve 1, 2, 4, and 8 bytes in memory, respectively. Each type allows us to store numeric values of different sizes. For example, byte_value stores 0x2A, which is 42 in decimal and 00101010 in binary. word_value stores 0x1234, which is 4660 in decimal, while dword_value stores 0x12345678 and qword_value stores 0x1122334455667788. Hexadecimal is a base-16 number system, while binary is a base-2 number system. We also use a signed integer, signed_number, with the value -37. Negative numbers are represented using the two's complement system, which allows the processor to perform arithmetic with both positive and negative numbers. Finally, qword_value uses the little-endian memory format, which means that its bytes are stored in reverse order, starting with the least significant byte. Therefore, 0x1122334455667788 is stored in memory as 88 77 66 55 44 33 22 11.

- Part D.
The MOV instruction is used to transfer data between registers and memory, while MOVZX copies a smaller value into a larger register and fills the remaining bits with zeros. Arithmetic instructions such as ADD, SUB, MUL, and DIV are used to perform addition, subtraction, multiplication, and division. The expected and actual results are compared in a table to verify that the calculations are correct. Finally, screenshots from SASM demonstrate the values stored in registers and memory during program execution, confirming that the instructions work as expected.

- Part E.
1. Install SASM and open it.
2. In Settings choose the NASM assembler, x86-64 mode, Intel syntax.
3. Open src/numeric_inspector.asm (File > Open) or paste its contents into a new project.
4. Press Build (assemble and link), then Debug > set a breakpoint on the last xor eax, eax (or step with F10).
5. Open Debug > Show registers and Show memory and inspect RAX–RDI and the .bss variables.

- Part F.
While doing this assignment, I learned how work with Assembly language. I learned how to declare different types of data, store them in a memory, perform arithmetic operations using instructions such as MOV, ADD, SUB, IMUL, and DIV. Register are used to temporarily store data to execution in the CPU, while memory holds the data and stores them. Instructions control how data moves between memory and registers.

 I faced some difficulties with understanding different data sizes and how to use registers for calculations, especially division and negative numbers. Unlike high-level languages such as C++ or Java, Assembly requires us to control each operation, memory, and registers by ourselves. In high-level languages, it is easier to write code because many things happen automatically. But in Assembly, we can better understand how the CPU works. Overall, this assignment helped me understand how the program works with memory and the CPU.

