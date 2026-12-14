function [ HAYATI_par, h_par, q_bar_par, type ] = POE2HAYATI_H(POE_par, type)


    n = size(POE_par,1) - 1;

    HAYATI_par = zeros(n + 1, 6);

    h_par = zeros(n,1);
    
    q_bar_par = zeros(n,1);
    
    POE_normalized = POE_par;

    for i = 1 : n
        
        q_bar_par(i) = norm(POE_par(i,1:3));
        POE_normalized(i,:) = POE_par(i,:) / q_bar_par(i);

        if n == 4
            q_bar_par(4) = norm(POE_par(4,4:6));
            POE_normalized(4,:) = POE_par(4,:) / q_bar_par(4);
        end
        
    end
    
    xi = POE_normalized(1,:);

    g = eye(4);

    for i = 1 : n
     
        if (type(i) == 1)
            
            [ theta, a, alpha, beta, h ] = POE2HAYATI_Joint_H(xi);
            HAYATI_par(i,:) = [ theta, 0, alpha, a, beta, 0 ];

        elseif (type(i) == 0)

            [theta, d, alpha, a, h] = POE2DH_Joint_H(xi);
            HAYATI_par(i,:) = [ theta, d, alpha, a, 0, 0 ];
        end

        h_par(i) = h;

        g = g * HAYATI(HAYATI_par(i,:));

        if i~=n
            xi = adM(inv(g)) * POE_normalized(i + 1, :)';
        
        end

    end

    [ theta, d, alpha, a, beta, b ] = POE2HAYATI_Tool( g \ se3Exp(POE_normalized(n+1,:)) );

    HAYATI_par(n + 1, :) = [ theta, d, alpha, a, beta, b ];
end