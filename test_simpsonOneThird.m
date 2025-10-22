% ==========================
% Test file for Simpson's 1/3 Rule
% ==========================

clc; clear;

% Define the function
f = @(x) x.^2 + 4*x + 4;  % Example: (x+2)^2

% Interval of integration
a = 0;
b = 2;

% Number of subintervals (must be even)
n = 8;

% Call the function
I = simpsonOneThird(f, a, b, n);

% Display the result
fprintf('Simpson 1/3 Approximate integral = %.10f\n', I);
