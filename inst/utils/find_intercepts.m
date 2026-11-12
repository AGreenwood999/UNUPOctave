function intercepts = find_intercepts(x, y)
    idx = find(y(1:end-1) .* y(2:end) <= 0);

    if isempty(idx)
        intercepts = [];
    else
        y1 = y(idx); 
        y2 = y(idx + 1);
        x1 = x(idx); 
        x2 = x(idx + 1);
        
        % Linear interpolation where x = 0
        intercepts = x1 - y1 .* (x2 - y1) ./ (y2 - y1);
    end
end

