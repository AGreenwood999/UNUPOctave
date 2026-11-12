function rows = log_magnetometry_results(data)
    names = fieldnames(data);

    rows{1} = ["Lot\t\tMass (mg Fe3O4)\t\tSaturation magnetization (EMU/gFe3O4)\t\tRemnant magnetization (EMU/gFe3O4)\t\tIntrinsic coercivity (kG)"];
    for i = 1:length(names)
        rows{i + 1} = [data.(names{i}).digestion.name, "\t\t", num2str(mean(data.(names{i}).digestion.sample_mass_Fe3O4) / 1000), "\t\t", num2str(data.(names{i}).Ms), "\t\t", num2str(data.(names{i}).Mr), "\t\t", num2str(data.(names{i}).Hci)];
    end
end
