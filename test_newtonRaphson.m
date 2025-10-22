% Example: Solve f(x) = x^3 - x^2 - 4 = 0

f = @(x) x.^3 - x.^2 - 4;   % Function
df = @(x) 3*x.^2 - 2*x;     % Derivative of f(x)

x0 = 2;        % Initial guess
tol = 1e-6;    % Tolerance
maxIter = 100; % Maximum iterations

% Run Newton-Raphson method
root = newtonRaphson(f, df, x0, tol, maxIter);

fprintf('Approximate root: %.6f\n', root);