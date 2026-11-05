% combine_samples  Merge multiple samples structs into one.
%
%   SAMPLES = combine_samples(SAMPLES1, SAMPLES2, ...) merges
%   any number of samples structs (as produced by get_samples.m,
%   get_phantom_samples.m, or similar) into one struct containing every
%   field from every input.
%
%   By default, a sample name appearing in more than one input struct is
%   treated as an error, since this is almost always an unintentional
%   copy-paste mistake (e.g. accidentally combining the same plate twice).
%
%   SAMPLES = combine_samples(..., "on_collision", MODE) sets
%   how a colliding name is handled instead:
%     "error" - (default) throw an error naming the offending sample
%     "warn"  - warn and keep the LATER struct's value for that sample --
%               use this for an intentional rerun (e.g. a sample redone
%               after a dilution mistake), so the corrected value wins
%               without erroring
%
%   "on_collision" and its value, if given, must be the final two
%   arguments.
function samples = combine_samples(varargin)
    on_collision = "error";
    if nargin >= 2 && ischar(varargin{end-1}) && strcmp(varargin{end-1}, "on_collision")
        on_collision = varargin{end};
        varargin(end-1:end) = [];
    end

    if !any(strcmp(on_collision, {"error", "warn"}))
        error(["combine_samples: unknown on_collision mode '", on_collision, "'. Expected 'error' or 'warn'."]);
    end

    samples = struct();
    for i = 1:length(varargin)
        names = fieldnames(varargin{i});

        for j = 1:length(names)
            if isfield(samples, names{j})
                if strcmp(on_collision, "error")
                    error(["combine_samples: sample '", names{j}, "' appears in more than one input -- pass \"on_collision\", \"warn\" to allow this (e.g. for an intentional rerun) and keep the later value."]);
                else
                    warning(["combine_samples: sample '", names{j}, "' appears in more than one input -- keeping the later value."]);
                end
            end
            samples.(names{j}) = varargin{i}.(names{j});
        end
    end
end

%!test
%! a.Sample1.value = 1;
%! b.Sample2.value = 2;
%! combined = combine_samples(a, b);
%! assert (sort(fieldnames(combined)), sort({"Sample1"; "Sample2"}));

%!test
%! a.Sample1.value = 1;
%! b.Sample1.value = 2;
%! combined = combine_samples(a, b, "on_collision", "warn");
%! assert (combined.Sample1.value, 2);

%!error combine_samples(struct("Sample1", struct("value", 1)), struct("Sample1", struct("value", 2)))

%!warning combine_samples(struct("Sample1", struct("value", 1)), struct("Sample1", struct("value", 2)), "on_collision", "warn")
