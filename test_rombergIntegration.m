% ==========================
% Test file for Romberg Integration
% ==========================

clc; clear;

% Define the function
f = @(x) x.^2 + 4*x + 4;   % Example: (x+2)^2

% Integration interval
a = 1;
b = 4;

% Romberg parameters
maxLevel = 10;  % number of refinement levels
tol = 1e-8;     % tolerance

% Call the Romberg integration function
I = rombergIntegration(f, a, b, maxLevel, tol);

% Display the result
fprintf('Romberg Approximate Integral = %.10f\n', I);
