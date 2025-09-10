function verifica_stab_robusta(G, k, plot_mu_M11)

    if nargin < 3   %se non lo passo, è falso, non stampo la norma
       plot_mu_M11 = false;
    end

    %definisco ciclo chiuso incerto
    Cloop = feedback(G*k, 1);

    %margine di guadagno e caso destabilizzante più vicino
    [stabmarg,wcu] = robstab(Cloop);
    stabmarg                            %il sistema rimane stabile finché l'incertezza sta sotto il suo "stabmarg" percentuale
    wcu                                 %il primo caso che destabilizza il sistema
    
    if plot_mu_M11

        %estraggo incertezza e relazione tra yd e ud
        [M11, Delta, blk] = get_M11_Delta_blk(Cloop);

        %calcolo di mu e disegno
        compute_plot_mu(M11, blk, 'mu plot of robust stability margins');
    end
    
end