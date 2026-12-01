function hs = add_all_infusions_to_axis(ax, varargin)
    if mod(length(varargin), 2) != 0
        error("varargin must be even")
    end

    hs = [];
    for i = 0:(length(varargin) / 2) - 1
        hs(end + 1) = add_infusion_line_to_axis(ax, varargin{i * 2 + 1}, varargin{i * 2 + 2});
    end
end
