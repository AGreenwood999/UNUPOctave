function samples = get_phantom_samples(data)
    % Note, this needs to be called after 'get_samples'

    suffixes = sort(unique(cellfun(@(x) strsplit(strrep(x, " ", ""), '_'){1, 2}, fieldnames(data.samples), "UniformOutput", false)));

    samples = struct();
    for i = 1:length(suffixes)
        sanitized_name = sanitize_fieldname(suffixes{i});

        names = {
            ["CC1_", suffixes{i}]
            ["CC2_", suffixes{i}]
            ["CC3_", suffixes{i}]
        };
        idxs = {
            select_wells(data.platemap, "CC1", "prefix") & select_wells(data.platemap, suffixes{i}, "suffix")
            select_wells(data.platemap, "CC2", "prefix") & select_wells(data.platemap, suffixes{i}, "suffix")
            select_wells(data.platemap, "CC3", "prefix") & select_wells(data.platemap, suffixes{i}, "suffix")
        };
        pinch_volume = [
            mean(data.platemap.PinchVolume(idxs{1}))
            mean(data.platemap.PinchVolume(idxs{2}))
            mean(data.platemap.PinchVolume(idxs{3}))
        ];


        samples.(sanitized_name).name = suffixes{i};

        samples.(sanitized_name).phantom_collection = mean(data.samples.(["Phantom_", suffixes{i}]).sample_mass_Fe3O4);
        samples.(sanitized_name).phantom_collection_std = std(data.samples.(["Phantom_", suffixes{i}]).sample_mass_Fe3O4);

        samples.(sanitized_name).cc_collections = [
            mean(data.samples.(["CC1_", suffixes{i}]).sample_mass_Fe3O4)
            mean(data.samples.(["CC2_", suffixes{i}]).sample_mass_Fe3O4)
            mean(data.samples.(["CC3_", suffixes{i}]).sample_mass_Fe3O4)
        ];
        samples.(sanitized_name).cc_collection = mean(samples.(sanitized_name).cc_collections);

        samples.(sanitized_name).loop_concentrations = samples.(sanitized_name).cc_collections ./ pinch_volume;
        samples.(sanitized_name).loop_concentration = mean(samples.(sanitized_name).loop_concentrations);
        samples.(sanitized_name).loop_concentration_std = std(samples.(sanitized_name).cc_collections);
    end

end
