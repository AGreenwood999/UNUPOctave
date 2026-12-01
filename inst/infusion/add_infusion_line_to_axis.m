function h = add_infusion_line_to_axis(ax, samples, plot_opts)
    masses = reduce_samples_to_Fe3O4_mass(samples);
    time = linspace(1, 20, 20);

    h = plot(ax, time, [masses.Fe3O4_mass], plot_opts{:});
end

