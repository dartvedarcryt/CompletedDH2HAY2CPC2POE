function [ HAYATI_par, h_par, q_bar_par, type, h_input ] = CPC2HAYATI_H(CPC_par, H_base, h_input, type, paral)

    n = size(CPC_par,1);

    HAYATI_par = zeros(n + 1, 6);
    q_bar_par = 0;

    h_par = zeros(n,1);

    H = H_base;

    if type(1) == 'H'
        xi_0 = [ 0 0 1 0 0 h_input(1)]';
    end

    if type(1) == 'R'
        xi_0 = [ 0 0 1 0 0 0]';
    end

    if type(1) == 'T'
        xi_0 = [ 0 0 0 0 0 1]';
    end
    
    xi = adM(H) *  xi_0;
    
    g = eye(4);


    for i = 1 : n
     
        if (paral(i) == 1)
            
            [ theta, a, alpha, beta, h ] = POE2HAYATI_Joint_H(xi);
            HAYATI_par(i,:) = [ theta, 0, alpha, a, beta, 0 ];

        elseif (paral(i) == 0)

            [theta, d, alpha, a, h] = POE2DH_Joint_H(xi);
            HAYATI_par(i,:) = [ theta, d, alpha, a, 0, 0 ];
        end

        h_par(i) = h;

        g = g * HAYATI(HAYATI_par(i,:));

        if i~=n

            if type(i+1) == 'H'
                xi_0 = [ 0 0 1 0 0 h_input(i+1)]';
            end
        
            if type(i+1) == 'R'
                xi_0 = [ 0 0 1 0 0 0]';
            end
        
            if type(i+1) == 'T'
                xi_0 = [ 0 0 0 0 0 1]';
            end

            H = H * CPC(CPC_par(i,:));

            xi = adM(inv(g)) * adM(H) * xi_0;
        
        end

    end

    H = H * CPC(CPC_par(end,:));

    [ theta, d, alpha, a, beta, b ] = POE2HAYATI_Tool( g \ H );

    HAYATI_par(n + 1, :) = [ theta, d, alpha, a, beta, b ];

end