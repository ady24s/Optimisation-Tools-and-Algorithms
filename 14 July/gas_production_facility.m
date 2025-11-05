%Exercise 2 Question 5
function capacity = gas_production_facility (m1,m2)
capacity = 61.8+ 5.72 * m1 + 0.2623 * (40 - m1) * log(m2 / 200)^(-0.85) + 0.087 * (40 - m1) * log(m2 / 200)+ 700.23 * m2^(-0.75);
end

% sample usage : gas_production_facility(2,3)

%function [out1, out2] = myFunction(input1, input2)
    %out1 = input1 + input2;
    %out2 = input1 * input2;
%end
