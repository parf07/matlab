function I = trapezoidalRule(f, a, b, n)
    % ==========================
    % Trapezoidal Rule Function
    % ==========================
    % f  - function handle
    % a  - lower limit
    % b  - upper limit
    % n  - number of subintervals
    %
    % I  - approximate integral value

    h = (b - a)/n;  % step size
    sum_val = 0;

    % Compute the sum for interior points
    for i = 1:n-1
        x = a + i*h;
        sum_val = sum_val + f(x);
    end

    % Trapezoidal rule formula
    I = (h/2) * (f(a) + 2*sum_val + f(b));

    % ========================
    % Plotting part
    % ========================
    X = linspace(a, b, 400);
    Y = f(X);

    figure
    plot(X, Y, 'b-', 'LineWidth', 2); hold on
    area(X, Y, 'FaceColor', [0.9 0.9 0.5], 'FaceAlpha', 0.5); % shaded area
    plot([a b], [0 0], 'k--'); % x-axis
    xlabel('x')
    ylabel('f(x)')
    title('Trapezoidal Rule Integration')
    legend('f(x)', 'Approximate Area', 'x-axis')
    grid on

    % ========================
    % Display solution on the graph
    % ========================
    text_pos_x = a + (b - a)/4;   % position of text in x-axis
    text_pos_y = max(Y)*0.8;      % position of text in y-axis
    text(text_pos_x, text_pos_y, ...
        sprintf('Approximate Integral = %.6f', I), ...
        'FontSize', 12, 'FontWeight', 'bold', 'Color', 'r');
end
