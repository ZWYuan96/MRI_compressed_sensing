function [k_pf] = partialFourier_ij(I, pixel_loc, k_us)
    [m, n] = size(I);
    [kx, ky] = find(k_us);

    I_ij = zeros(size(I));
    I_ij(pixel_loc) = I(pixel_loc);
    
    I_ij = I;
    % fourier transform 
    k_pf = zeros(size(k_us));
    for ii = 1:length(kx) % fill each k space by order
        kxi = kx(ii);
        kyi = ky(ii);
        
        k_pf_ii = 0;
        for xx = 1:m
            for yy = 1:n
                k_pf_ii = k_pf_ii + I_ij(xx, yy)*exp(-1i*2*pi*(kxi*xx/m + kyi*yy/n));
            end
        end
        k_pf(kxi, kyi) = k_pf_ii;
    end
end