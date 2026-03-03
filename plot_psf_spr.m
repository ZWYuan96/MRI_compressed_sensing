function plot_psf_spr(us_map, ind)

    [spr, psf, pixel] = SPR_PSF_ij(us_map, ind);

    figure;
    subplot 141
    imshow(us_map)
    title('Sampling map')

    subplot 142
    imshow(pixel);
    title('Pick 1 Pixel')
    colorbar

    subplot 143
    imshow(psf, [0 max(psf, [], 'all')/2]);
    colorbar
    title('PSF of the Pixel')
    set(gcf, 'Position', [1 1 1600 400])

    subplot 144
    hold on 
    plot(spr, '.', 'DisplayName', 'SPR at each pixel');
    plot([1 length(spr)], [max(spr) max(spr)], 'r-', 'DisplayName', 'Max SPR - Coherence')
    % legend('Location', 'best');
    % legend('boxoff')
    
    title(['The coherence is: ', num2str(max(spr))])
    ylabel('SPR');
    ax = gca;
    ax.YScale = 'log';
    ax.YLim = [min([1e-6, min(spr)]), 1.1];
    ax.XLim = [1 length(spr)];
end