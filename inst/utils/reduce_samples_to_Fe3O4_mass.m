function samples_out = reduce_samples_to_Fe3O4_mass(samples, sort)
    if nargin == 1 || sort 
        names = sort(fieldnames(samples));
    else
        names = fieldnames(samples);
    end

    for i = 1:length(names)
        samples_out(i).name = samples.(names{i}).name;
        samples_out(i).Fe3O4_mass = mean(samples.(names{i}).sample_mass_Fe3O4);
    end
end
