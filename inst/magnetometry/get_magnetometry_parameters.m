function [remnant_magnetization, intrinsic_coercivity, saturation_magetization] = get_magnetometry_parameters(data)
    remnant_magnetization = mean(abs(find_intercepts(data.emu_g, data.G/1000)));
    intrinsic_coercivity = mean(abs(find_intercepts(data.G/1000, data.emu_g)));
    saturation_magetization = mean(abs([max(data.emu_g), min(data.emu_g)]));
end
