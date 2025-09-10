function compute_plot_mu(M, blk, freq_range, plot_title)
    %DISEGNA LA STRUCTURED SINGULAR VALUE μ (upper bound) in scala logaritmica.
    %
    % freq_range: [min_exp, max_exp] per logspace (default [-3, 3])
    % plot_title: titolo del grafico (default 'Mu plot of robust stability margins')

    if nargin < 4
        plot_title = 'Mu plot of robust stability margins';
    end

    if nargin < 3
        freq_range = [-3, 3]; % Default
    end

    % Griglia di frequenze
    omega = logspace(freq_range(1), freq_range(2), 100);
    
    % Sistema valutato sulla griglia
    M_jw = frd(M, omega);
    
    % Calcolo della mu strutturata
    mubnds = mussv(M_jw, blk, 's');

    % Se l'output è un oggetto FRD, estrai i dati numerici
    if isa(mubnds, 'frd')
        mu_upper = squeeze(mubnds.ResponseData(1,2,:));  % Upper bound
    else
        mu_upper = mubnds(:,2);
    end

    % Plot su scala logaritmica
    semilogx(omega, mu_upper, 'r', 'LineWidth', 1.5); hold on;
    yline(1, 'k--', 'LineWidth', 1.2);  % Soglia μ = 1
    grid on;
    hold off;

    % Etichette e legenda
    xlabel('Frequency (rad/s)');
    ylabel('Mu upper bound');
    title(plot_title);
end
