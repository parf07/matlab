function I = simpsonOneThird(f, a, b, n)
    % ==========================
    % Simpson's 1/3 Rule Function
    % ==========================
    % f - function handle
    % a - lower limit
    % b - upper limit
    % n - number of subintervals (must be even)
    %
    % I - approximate integral

    if mod(n, 2) ~= 0
        error('n must be even for Simpson''s 1/3 rule.');
    end

    h = (b - a)/n;
    sum_odd = 0;
    sum_even = 0;

    for i = 1:n-1
        x = a + i*h;
        if mod(i, 2) == 0
            sum_even = sum_even + f(x);
        else
            sum_odd = sum_odd + f(x);
        end
    end

    I = (h/3) * (f(a) + 4*sum_odd + 2*sum_even + f(b));

    % ========================
    % Plotting part
    % ========================
    X = linspace(a, b, 400);
    Y = f(X);

    figure
    plot(X, Y, 'b-', 'LineWidth', 2); hold on
    area(X, Y, 'FaceColor', [0.9 0.9 0.5], 'FaceAlpha', 0.5);
    plot([a b], [0 0], 'k--');
    xlabel('x')
    ylabel('f(x)')
    title('Simpson''s 1/3 Rule Integration')
    legend('f(x)', 'Approximate Area', 'x-axis')
    grid on
end
