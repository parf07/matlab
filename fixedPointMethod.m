function root = fixedPointMethod(g, x0, tol, maxIter)
    % ===============================================
    % Fixed Point Iteration Method
    % ===============================================
    % g        - function handle (rearranged form of equation x = g(x))
    % x0       - initial guess
    % tol      - tolerance (stopping criterion)
    % maxIter  - maximum number of iterations
    %
    % root     - approximate root
    % ===============================================

    fprintf('Fixed Point Iteration Method\n');
    fprintf('--------------------------------------\n');
    fprintf('Iter\t   x(i)\t\t   x(i+1)\t\t   |x(i+1)-x(i)|\n');
    fprintf('--------------------------------------\n');

    for i = 1:maxIter
        x1 = g(x0);
        err = abs(x1 - x0);
        fprintf('%d\t%10.6f\t%10.6f\t%10.6f\n', i, x0, x1, err);

        if err < tol
            fprintf('--------------------------------------\n');
            fprintf('Converged after %d iterations.\n', i);
            root = x1;
            
            % Plot convergence
            figure;
            x = linspace(x1-2, x1+2, 400);
            plot(x, g(x), 'b-', 'LineWidth', 2); hold on;
            plot(x, x, 'r--', 'LineWidth', 1.5);
            plot(x1, g(x1), 'ko', 'MarkerFaceColor', 'r');
            xlabel('x');
            ylabel('g(x)');
            title(sprintf('Fixed Point Iteration (Root ≈ %.6f)', x1));
            legend('g(x)', 'y = x', 'Fixed Point', 'Location', 'best');
            grid on;
            return;
        end
        x0 = x1;
    end

    fprintf('--------------------------------------\n');
    fprintf('Did not converge after %d iterations.\n', maxIter);
    root = x1;
end