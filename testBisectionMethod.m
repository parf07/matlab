% Define the function
f = @(x) x.^3 - x.^2 -1;  % Example function

% Input interval [a,b]
a = -2;
b = 2;

% Error tolerance
tol = 1e-9;
maxIter = 200;

result = bisectionMethod(f,a,b,maxIter,tol);

disp(result)