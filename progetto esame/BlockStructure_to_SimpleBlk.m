function blk = BlockStructure_to_SimpleBlk(BlockStructure)
    %EFFETTUA LA CONVERSIONE tra BlockStructure di nuovo tipo (restituita da lftdata)
    %in vecchio tipo.
    %
    % NOTA: non tengo conto della differenza tra le perturbazioni
    % reali/complesse perché il plot di mu non viene bene quando si usano reali.

    blk = [];
    
    for i = 1:length(BlockStructure)

        % Analizzo incertezza per incertezza
        incertezza = BlockStructure(i);
       
        if incertezza.Size(1) == 1 && incertezza.Size(2) == 1
            % Singola perturbazione, ripetuta Occurencies volte
            blk = [blk; [incertezza.Occurrences 0]]; % [r 0] perturbazioni diagonali
        else
           % Blocco quadrato ripetuto Occurencies volte
           for j = 1:incertezza.Occurrences
               blk = [blk; [incertezza.Size(1) incertezza.Size(2)]];
           end
        end
    
    end
end
