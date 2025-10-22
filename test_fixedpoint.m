% Example: Solve x = cos(x)
g = @(x) cos(x);

x0 = 0.5;         % initial guess
tol = 1e-6;       % tolerance
maxIter = 100;    % maximum iterations

root = fixedPointMethod(g, x0, tol, maxIter);
fprintf('Approximate root: %.6f\n', root);