isp = fftshift(ifft2(ksp)); % reconstruct the image from skp

figure;
subplot 121; histogram(abs(ksp)) % check the range of kspace magnitude
subplot 122; histogram(abs(isp)) % check the range of magnitude image

figure;
subplot 121;imshow(abs(ksp), [0 1e-3]) % visualize k-space data
subplot 122; imshow(abs(isp), [0 5e-7]) % visualize image     

%%
us_map = ones(size(isp));

[m,n] = size(isp);
I_ij = abs(isp);

K_ij = fft2(I_ij);
% K_ij_us = fftshift(fftshift(K_ij).*us_map);
K_ij_us = fftshift(K_ij).*us_map;
K_ij_us_s = fftshift(K_ij_us);

figure;
subplot 131
imshow(abs(K_ij), [0 1e-3]);
subplot 132
imshow(abs(K_ij_us), [0 1e-3]);
subplot 133
imshow(abs(K_ij_us_s), [0 1e-3]);

I_ij_us = ifft2(K_ij_us);
I_ij_us_s = ifft2(K_ij_us_s);

psf_i = abs(I_ij_us);

figure;
subplot 131;
imshow(I_ij, [0 5e-7]);
subplot 132
imshow(abs(I_ij_us), [0 5e-7])
subplot 133
imshow(abs(I_ij_us_s), [0 5e-7])

figure;
subplot 131;
histogram(I_ij);
subplot 132
histogram(abs(I_ij_us))
subplot 133
histogram(abs(I_ij_us_s))