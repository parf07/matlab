% ==========================
% Test file for trapezoidalRule
% ==========================

clc; clear;

% Define the function
f = @(x) x.^2 + exp(2*x) + 5;  % Example: (x+1)^2

% Interval of integration
a = 2;
b = 9;

% Number of subintervals
n = 2;

% Call the function
I = trapezoidalRule(f, a, b, n);

% Display the result
fprintf('Approximate integral value = %.10f\n', I);
