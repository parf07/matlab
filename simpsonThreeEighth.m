function I = simpsonThreeEighth(f, a, b, n)
    % ==========================
    % Simpson's 3/8 Rule Function
    % ==========================
    % f - function handle
    % a - lower limit
    % b - upper limit
    % n - number of subintervals (must be a multiple of 3)
    %
    % I - approximate integral

    % Check that n is a multiple of 3
    if mod(n, 3) ~= 0
        error('n must be a multiple of 3 for Simpson''s 3/8 rule.');
    end

    % Step size
    h = (b - a) / n;

    % Initialize sums
    sum_3 = 0;      % for terms where i is a multiple of 3
    sum_not3 = 0;   % for all other terms

    % Summation loop
    for i = 1:n-1
        x = a + i*h;
        if mod(i, 3) == 0
            sum_3 = sum_3 + f(x);
        else
            sum_not3 = sum_not3 + f(x);
        end
    end

    % Simpson's 3/8 formula
    I = (3*h/8) * (f(a) + 3*sum_not3 + 2*sum_3 + f(b));

    % ========================
    % Plotting part
    % ========================
    X = linspace(a, b, 400);
    Y = f(X);

    figure
    plot(X, Y, 'b-', 'LineWidth', 2); hold on
    area(X, Y, 'FaceColor', [0.7 0.9 0.7], 'FaceAlpha', 0.5);
    plot([a b], [0 0], 'k--');
    xlabel('x')
    ylabel('f(x)')
    title('Simpson''s 3/8 Rule Integration')
    legend('f(x)', 'Approximate Area', 'x-axis')
    grid on
end