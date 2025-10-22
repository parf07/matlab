function root = newtonRaphson(f, df, x0, tol, maxIter)
    % ===========================================
    % Newton-Raphson Method for finding roots
    % ===========================================
    % f        - function handle
    % df       - derivative of f
    % x0       - initial guess
    % tol      - tolerance for convergence
    % maxIter  - maximum number of iterations
    %
    % root     - approximate root
    % ===========================================

    fprintf('Newton-Raphson Method Iterations\n');
    fprintf('---------------------------------------------\n');
    fprintf('Iter\t   x(i)\t\t   x(i+1)\t\t   |x(i+1) - x(i)|\n');
    fprintf('---------------------------------------------\n');

    for i = 1:maxIter
        fx = f(x0);
        dfx = df(x0);

        if dfx == 0
            error('Derivative is zero. Method fails.');
        end

        % Newton-Raphson formula
        x1 = x0 - fx/dfx;
        err = abs(x1 - x0);

        fprintf('%d\t%10.6f\t%10.6f\t%10.6f\n', i, x0, x1, err);

        if err < tol
            fprintf('---------------------------------------------\n');
            fprintf('Converged after %d iterations.\n', i);
            root = x1;

            % Plotting section
            figure;
            x = linspace(x1 - 2, x1 + 2, 400);
            y = f(x);
            plot(x, y, 'b-', 'LineWidth', 2); hold on;
            plot([min(x) max(x)], [0 0], 'k--'); % x-axis
            plot(root, f(root), 'ro', 'MarkerFaceColor', 'r');
            xlabel('x');
            ylabel('f(x)');
            title(sprintf('Newton-Raphson Method (Root ≈ %.6f)', root));
            legend('f(x)', 'x-axis', 'Approximate Root', 'Location', 'best');
            grid on;
            return;
        end

        x0 = x1;
    end

    fprintf('---------------------------------------------\n');
    fprintf('Did not converge after %d iterations.\n', maxIter);
    root = x1;
end