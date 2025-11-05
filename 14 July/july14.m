prompt = "Enter a number ";
a = input(prompt);
if a > 0
    disp('The number is positive.');
elseif a < 0
    disp('The number is negative.');
else
    disp('The number is zero.');
end

% rand is equivalent to (0,1) - equilavent distribution

%%

rand (2,5) % 2 rows 5 columns
5*rand (2,5);
randomNumber = rand(1) * 5; 
disp(['Random number between 0 and 5: ', num2str(randomNumber)]);

randomNumber10to20 = 10 + (rand(1) * 10); 
disp(['Random number between 10 and 20: ', num2str(randomNumber10to20)]);

%randi - random integer
random_number = randi([10, 20]);

random = randi(10,100,1) % 10 rows 1 columns
randi (10) % any random number between 1 to 10

%r3 = randi([imin,imax],m,n) 

%int bwtween 10 and 20 with size 1,5
randi([10,20],1,5)

% random permutation of integers from 1 to 10
randomPermutation = randperm(10);
disp(['Random permutation of integers from 1 to 10: ', num2str(randomPermutation)]);
randperm (10,5)
%% 
% 10 random numbers in a 2D array with lower bound -100 and upper bound 100
lowerBound = -100;
upperBound = 100;
randomNumbers2D = randi([lowerBound, upperBound], 2, 10);
disp('Random 2D array of numbers between -100 and 100:');
disp(randomNumbers2D);

%%
[x1,x2,x3,x4] = [Wc,Wv,Ri,Ls];
%%
randomNumber = randi([1, 100]);
    if mod(randomNumber, 2) == 0
        fprintf('The number %d is even.\n', randomNumber);
    else
        fprintf('The number %d is odd.\n', randomNumber);
    end
    %%
isDivisible = mod(j, 5) == 0;
   j = 10

   %%
% Q1: Generate random integer between 1 and 100
num = randi([1, 100]);
fprintf('Generated number: %d\n', num);

% Check if number is even or odd
if mod(num, 2) == 0
    disp('The number is EVEN');
else
    disp('The number is ODD');
end

%%
% Q2: Check divisibility by 5
j = input('Enter a number: ');

if mod(j, 5) == 0
    fprintf('%d is divisible by 5\n', j);
else
    fprintf('%d is NOT divisible by 5\n', j);
end
