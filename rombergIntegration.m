function I = rombergIntegration(f, a, b, maxLevel, tol)
    % ==========================
    % Romberg Integration Function
    % ==========================
    % f         - function handle
    % a, b      - integration interval
    % maxLevel  - maximum level of refinement
    % tol       - tolerance for stopping
    %
    % I         - approximate integral

    % R(i,j) will store Romberg table
    R = zeros(maxLevel, maxLevel);

    % Step 1: R(1,1) using basic trapezoidal rule
    R(1,1) = (b - a) * (f(a) + f(b)) / 2;

    % Step 2: Refinement
    for i = 2:maxLevel
        % Trapezoidal refinement
        n = 2^(i-2);  % number of new points
        h = (b - a)/ (2^(i-1));
        x = a + h*(1:2:2*n-1);
        R(i,1) = 0.5*R(i-1,1) + h*sum(f(x));

        % Richardson extrapolation
        for k = 2:i
            R(i,k) = R(i,k-1) + (R(i,k-1)-R(i-1,k-1)) / (4^(k-1)-1);
        end

        % Stopping criterion
        if abs(R(i,i)-R(i-1,i-1)) < tol
            break;
        end
    end

    I = R(i,i);
    disp(R);

    % ========================
    % Plotting part
    % ========================
    X = linspace(a, b, 400);
    Y = f(X);

    figure
    plot(X, Y, 'b-', 'LineWidth', 2); hold on
    area(X, Y, 'FaceColor', [0.8 0.95 0.8], 'FaceAlpha', 0.6);
    plot([a b], [0 0], 'k--');
    xlabel('x')
    ylabel('f(x)')
    title('Romberg Integration')
    legend('f(x)', 'Approximate Area', 'x-axis')
    grid on
end
