function [spr, psf_i, I_ij] = SPR_PSF_ij(us_map, indi)
    [m,n] = size(us_map);
    I_ij = zeros(m,n);
    I_ij(indi) = 1;
    % calculate PSF
    K_ij = fft2(I_ij);
    K_ij_us = fftshift(K_ij).*us_map;
    I_ij_us = ifft2(K_ij_us);
    psf_i = abs(I_ij_us);
    
    % calculate SPR
    psf = psf_i./psf_i(indi);
    psf(indi) = 0;
    spr = psf(:);

    % figure;
    % subplot 121;
    % imshow(I_ij);
    % subplot 122
    % imshow(abs(I_ij_us), [0 0.5])
end