function estimate_axis_crossing(x, y, x0)
    f_interp = @(xi) interp1(x, y, xi, 'linear');
    
    % Provide an initial guess where you visually see a sign change
    x_crossing = fzero(f_interp, x0)
end
