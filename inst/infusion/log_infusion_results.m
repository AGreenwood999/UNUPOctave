function rows = log_infusion_reults(samples)
    sample_masses = reduce_samples_to_Fe3O4_mass(samples);

    rows{1} = "Sample\t\tMass (ug_Fe3O4)";
    for i = 1:length(sample_masses)
        rows{i + 1} = [sample_masses(i).name, "\t\t", num2str(sample_masses(i).Fe3O4_mass)];
    end

    for i = 1:length(rows)
        disp(rows{i})
    end
end
