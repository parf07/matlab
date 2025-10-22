function I = rectungulerRule(fun, a, b, n)

    h = (b - a) / n;        % Step size
    sumXi = 0;              % Initialize sum

    % Create points for plotting
    x = linspace(a, b, 1000);
    y = fun(x);

    % Plot function
    figure;
    plot(x, y, 'g', 'LineWidth', 1.5); hold on;
    xlabel('x'); ylabel('f(x)');
    title('Rectangular (Midpoint) Rule Approximation');
    grid on;

    % Draw rectangles (midpoint rule)
    for i = 1:n
        x_left = a + (i-1)*h;
        x_right = a + i*h;
        x_mid = (x_left + x_right)/2;
        y_mid = fun(x_mid);

        % Rectangle shading
        fill([x_left x_right x_right x_left], [0 0 y_mid y_mid], ...
             'b', 'FaceAlpha', 0.2, 'EdgeColor', 'k');
        
        sumXi = sumXi + y_mid;
    end

    I = sumXi * h;  % Final integral value

    % Display result on plot
    text((a+b)/2, max(y)*0.9, sprintf('Approx. Integral = %.4f', I), ...
         'HorizontalAlignment', 'center', 'FontSize', 10, 'FontWeight', 'bold');
end
