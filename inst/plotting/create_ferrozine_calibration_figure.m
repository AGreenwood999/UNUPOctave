% This is what I use as default, your experience may vary. 
% TODO: Make a config file that could control all the options that are here

function [fig, ax, h] = create_ferrozine_calibration_figure(ferrozine)
    fig = figure(
        "position", [0 0 900 650]
    );
    ax = axes(
        "linewidth", 2,
        "ticklength", [0.02, 0.02],
        "fontsize", 25,
        "xlabel", "Fe concentration (ug/mL)",
        "ylabel", "Absorbance"
    );
    hold on
    
    [h.standards.scatter, h.standards.scatter, h_leg] = add_standards_curve_to_axis(ax, ferrozine);
    [h.samples, samples_leg, samples_labels] = add_all_samples_to_axis(ax, ferrozine, {"markersize", 15}, {});
    
    h.txt = text(0.5, 0.95, ferrozine.standards.fit_text, "units", "normalized", "fontsize", 25);
    
    h.legend = legend(ax, [h_leg, samples_leg], {"Standards data and fit", samples_labels{:}}, "location", "northwest", "fontsize", 20);
end

