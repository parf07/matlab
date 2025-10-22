% Define the function
f = @(x) x.^5 - x.^2 - 4;

% Initial guesses
x0 = 1;
x1 = 2;

% Parameters
tol = 1e-1;
maxIter = 7;

% Run Secant method
root = secantMethod(f, x0, x1, tol, maxIter);

fprintf('Approximate root: %.6f\n', root);