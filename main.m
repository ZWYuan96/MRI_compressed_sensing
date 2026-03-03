% A throughout implementation of compressed sensing 

%% visualize the data

isp = fftshift(ifft2(ksp)); % reconstruct the image from skp

figure;
subplot 121; histogram(abs(ksp)) % check the range of kspace magnitude
subplot 122; histogram(abs(isp)) % check the range of magnitude image

figure;
subplot 121;imshow(abs(ksp), [0 1e-3]) % visualize k-space data
subplot 122; imshow(abs(isp), [0 5e-7]) % visualize image 

%% explain sparsity here. 
% 
% Do sparsifying transform and then recon with
% subset data
%

%% explain incoherence here. 
% 
% Implement PSF and TPSF
%

% PSF exmaple
siz = 64;
ind = round(siz*siz/3 + siz/2);

% fully sample and the psf
us0 = ones(siz);

% 1d undersample by a factor of 4
us_4phase = zeros(siz);
us_4phase(1:4:end, :) = 1;

% 1d random undersample
randess = 0.6;
us_randPhase = zeros(siz);
samp_vec = rand(siz, 1);
samp_vec(samp_vec < randess) = 0;
samp_vec(samp_vec > 0) = 1;
us_randPhase(find(samp_vec), :) = 1;

% 2d random undersample 
randness = 0.9;
us_rand = rand(siz);
us_rand(us_rand < randness) = 0;
us_rand(us_rand > 0) = 1;

% plotting 
plot_psf_spr(us0, ind)
plot_psf_spr(us_4phase, ind);
plot_psf_spr(us_randPhase, ind)
plot_psf_spr(us_rand, ind)
%% explain sequence design (how to undersampling)


%% explain reconstruction 