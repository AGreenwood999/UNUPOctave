% log_phantom_results  Print a formatted table of phantom-experiment results.
%
%   log_phantom_results(PHANTOM_SAMPLES) prints one row per phantom ID from
%   a phantom-summary struct as produced by get_phantom_samples.m (or
%   several such structs merged with combine_samples, if a
%   phantom experiment spans multiple plates), showing the individual
%   CC1/CC2/CC3 loop concentrations alongside their average and std --
%   matching the reporting format the lab already uses. This function only
%   formats and prints -- all computation lives in get_phantom_samples.m,
%   so the two can never disagree about how a number was derived.
function rows = log_phantom_results(phantom_samples)
    ids = sort(fieldnames(phantom_samples));

    rows = cell(length(ids) + 1, 1);
    rows{1} = "Name\t\tPhantom\t\tCC1\t\tCC2\t\tCC3\t\tCC Average";
    for i = 1:length(ids)
        s = phantom_samples.(ids{i});
        rows{i+1} = [
            s.name, "\t\t",...
            num2str(s.phantom_collection), "\t\t",...
            num2str(s.cc_collections(1)), "\t\t",...
            num2str(s.cc_collections(2)), "\t\t",...
            num2str(s.cc_collections(3)), "\t\t",...
            num2str(s.cc_collection), "\t\t",...
        ];
    end

    for i = 1:length(ids) + 1
        disp(rows{i})
    end
end
