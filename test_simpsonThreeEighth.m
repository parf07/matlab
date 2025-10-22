% ==========================
% Test file for Simpson's 3/8 Rule
% ==========================

clc; clear;

% Define the function
f = @(x) x.^3 - x.^2 + 4;

% Interval of integration
a = -6;
b = 4;

% Number of subintervals (must be multiple of 3)
n = 15;

% Call the function
I = simpsonThreeEighth(f, a, b, n);

% Display the result
fprintf('Simpson 3/8 Approximate integral = %.10f\n', I);
