function data = load_magnetometry_data(magnetometry_file, digestion_data)
    [_num, _txt, _raw] = xlsread(magnetometry_file);

    % TODO: This should error if it's not/more than one are found
    idx = cellfun(@(x) strcmp(x, "G cm^3"), _txt);
    [i,j] = find(idx);

    % WARN: It is yet to be seen how fragile this is 
    data.digestion = digestion_data;
    data.G = [_raw{i+1:end, 1}](:);
    data.emu = [_raw{i+1:end, j}](:);
    data.emu_g = data.emu / (mean(digestion_data.sample_mass_Fe3O4) / 1000000);

    [data.Mr, data.Hci, data.Ms] = get_magnetometry_parameters(data);
end
