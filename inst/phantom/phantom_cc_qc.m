function log = phantom_cc_qc(data)
    names = fieldnames(data);

    log = {"Sample\t\tCC RSD\t\tAnalysis"};
    for i = 1:length(names)
        rsd = data.(names{i}).loop_concentration_std / data.(names{i}).loop_concentration;
        if rsd <= 0.05
            log{i + 1} = sprintf("%s\t\t%.2d\t\tPassed ✓", data.(names{i}).name, rsd);
        else 
            log{i + 1} = sprintf("%s\t\t%.2d\t\tFailed ✗ (%d, %d, %d)", data.(names{i}).name, rsd, data.(names{i}).loop_concentrations);
        end
    end

    for i = 1:length(log)
        disp(log{i})
    end
end

