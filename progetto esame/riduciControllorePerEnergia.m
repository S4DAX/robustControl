function k_red = riduciControllorePerEnergia(k, sogliaEnergia)
    %RIDUCE IL CONTROLLORE mantenendo energia ≥ sogliaEnergia (default 0.99)

    if nargin < 2
        sogliaEnergia = 0.99;  % default 99%
    end

    % 1. Hankel singular values
    hsv = hsvd(k);

    % 2. Energia cumulata normalizzata
    cumEnergia = cumsum(hsv) / sum(hsv);

    % 3. Trova ordine minimo che supera la soglia
    order_chosen = find(cumEnergia >= sogliaEnergia, 1);

    % 4. Riduzione automatica con balred
    k_red = balred(k, order_chosen);

    % 5. Energia effettivamente mantenuta
    energy_ratio = cumEnergia(order_chosen);

    % 6. Messaggio riepilogo
    fprintf('Ordine scelto: %d (Energia mantenuta: %.4f)\n', order_chosen, energy_ratio);
end
