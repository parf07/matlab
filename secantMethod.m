function root = secantMethod(f, x0, x1, tol, maxIter)
    % ===========================================
    % Secant Method for finding roots of equations
    % ===========================================
    % f        - function handle
    % x0, x1   - initial guesses
    % tol      - tolerance for convergence
    % maxIter  - maximum number of iterations
    %
    % root     - approximate root
    % ===========================================

    fprintf('Secant Method Iterations\n');
    fprintf('---------------------------------------------\n');
    fprintf('Iter\t   x0\t\t   x1\t\t   x2\t\t   |x2 - x1|\n');
    fprintf('---------------------------------------------\n');

    for i = 1:maxIter
        f0 = f(x0);
        f1 = f(x1);
        
        if f1 - f0 == 0
            error('Division by zero: f(x1) - f(x0) = 0');
        end

        % Secant formula
        x2 = x1 - f1 * ((x1 - x0) / (f1 - f0));
        err = abs(x2 - x1);
        fprintf('%d\t%10.6f\t%10.6f\t%10.6f\t%10.6f\n', i, x0, x1, x2, err);

        if err < tol
            fprintf('---------------------------------------------\n');
            fprintf('Converged after %d iterations.\n', i);
            root = x2;

            % Plotting section
            figure;
            x = linspace(min([x0 x1])-1, max([x0 x1])+1, 400);
            y = f(x);
            plot(x, y, 'b-', 'LineWidth', 2); hold on;
            plot([min(x) max(x)], [0 0], 'k--'); % x-axis
            plot(root, f(root), 'ro', 'MarkerFaceColor', 'r');
            xlabel('x');
            ylabel('f(x)');
            title(sprintf('Secant Method (Root ≈ %.6f)', root));
            legend('f(x)', 'x-axis', 'Approximate Root', 'Location', 'best');
            grid on;
            return;
        end

        % Update values
        x0 = x1;
        x1 = x2;
    end

    fprintf('---------------------------------------------\n');
    fprintf('Did not converge after %d iterations.\n', maxIter);
    root = x2;
end