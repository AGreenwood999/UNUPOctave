function [h_scatter, h_line] = add_magnetometry_curve_to_axis(ax, data, scatter_opts, line_opts)
    h_scatter = plot(ax, data.G / 1000, data.emu_g, "marker", "o", "linestyle", "none", scatter_opts{:});
    h_line = plot(ax, data.G / 1000, data.emu_g, line_opts{:});
end
