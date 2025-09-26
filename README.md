# Inclusive-Prefix-Sum-in-assembly-x86
This program takes input a 2D array and calculates the Inclusive Prefix Sum for every line.

The IPS algorithm should be applied separately to each row of the input table.IPS is an operation on tables in which the element at index 𝑗
in the output table is obtained by summing all the elements of the input table up to j and including the element at index 𝑗
For example, if a row of the input table is [2, 4, 1, 5, 3], the corresponding row of the output table should be [2, 6, 7, 12, 15].

The diffuculty that we have in assembly:

In x86 assembly, to display a number that has more than one digit on the screen, you need to display each digit separately. This happens because the ASCII table can only represent the numbers from 0 to 9. For example, if you have stored the number 64 in a register and try to display it, you will get the corresponding ASCII character, which is @. Therefore, a different approach is needed to display numbers with more than one digit on the screen.

In the implementation, after calculating the sum for each number, we perform successive divisions by 10 in order to extract the individual digits and display them on the screen.

Note:The implementation works correctly for numbers with up to two digits.
