%Exercise 2 Question 1
function checkRandomInteger()
randomNumber = randi([1, 100]);
    if mod(randomNumber, 2) == 0
        fprintf('The number %d is even.\n', randomNumber);
    else
        fprintf('The number %d is odd.\n', randomNumber);
    end
end