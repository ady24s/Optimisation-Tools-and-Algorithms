% Q1: Create a 5x6 matrix and perform operations
matrix = randi(100, 5, 6);  
disp('Matrix:');
disp(matrix);

% i) Sum of all rows
row_sums = sum(matrix, 2); 
disp('Sum of each row:');
disp(row_sums);

% ii) Sum of all columns
col_sums = sum(matrix, 1);  
disp('Sum of each column:');
disp(col_sums);

% iii) Sum of all elements
total_sum = sum(matrix(:)); 
disp('Total sum of all elements:');
disp(total_sum);

%% Q2: Factorial of a number
n = input('Enter a number to find its factorial: ');
fact = 1;

for i = 1:n
    fact = fact * i;
end

fprintf('Factorial of %d is %d\n', n, fact);

%% Q3: Switch-case grade calculator
score = input('Enter the score (0 to 100): ');

switch true
    case (score >= 0 && score <= 39)
        grade = 'F';
    case (score >= 40 && score <= 59)
        grade = 'C';
    case (score >= 60 && score <= 79)
        grade = 'B';
    case (score >= 80 && score <= 100)
        grade = 'A';
    otherwise
        grade = 'Invalid Score';
end

fprintf('Grade: %s\n', grade);

%% Q4: Power function with two return values
a = input('Enter first number a: ');
b = input('Enter second number b: ');

[res1, res2] = powerFunction(a, b);

fprintf('a^b = %.2f\n', res1);
fprintf('b^a = %.2f\n', res2);

% Function definition
function [p1, p2] = powerFunction(a, b)
    p1 = a^b;
    p2 = b^a;
end

