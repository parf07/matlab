function X = bisectionMethod(f, a, b, maxIter, tol)
    % Check initial interval
    if f(a)*f(b) > 0
        error('f(a) and f(b) must have opposite signs');
    end

    for i = 1:maxIter
        % Midpoint
        c = (a + b)/2;

        % Stopping criteria
        if abs(f(c)) < tol        % function value criterion
            fprintf('Stopped: |f(c)| < tol at iteration %d\n', i);
            break;
        elseif abs(b - a) < tol   % interval width criterion
            fprintf('Stopped: interval < tol at iteration %d\n', i);
            break;
        end

        % Update interval
        if f(a)*f(c) < 0
            b = c;
        else
            a = c;
        end
    end

    X = c;  % Approximate root

    % ========================
    % Plotting part
    % ========================
    x = linspace(a-1, b+1, 400);
    y = f(x);

    figure
    plot(x, y, 'b-', 'LineWidth', 2); hold on
    plot([a b], [0 0], 'k--')  % x-axis
    plot(X, f(X), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r')
    xlabel('x')
    ylabel('f(x)')
    title('Bisection Method Root Plot')
    grid on
    legend('f(x)', 'x-axis', 'Root')
end
