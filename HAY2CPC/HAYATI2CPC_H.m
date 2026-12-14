function [ CPC_par, h_par, q_bar_par, type, h_input ] = HAYATI2CPC_H(HAYATI_par, H_base, h_input, type)

    n = size(HAYATI_par,1);

    CPC_par = zeros(n + 1, 7);
    q_bar_par = 0;

    h_par = zeros(n,1);

    H = H_base;

    xi_0 = [ 0 0 1 0 0 h_input(1)]';

    xi = adM(H) *  xi_0;
    
    g = eye(4);


    for i = 1 : n

        [ b, l, beta, h ] = POE2CPC_Joint_H(xi);

        CPC_par(i,:) = [ b, l, beta ];



        g = g * CPC(CPC_par(i,:));

        if i~=n

            xi_0 = [ 0 0 1 0 0 h_input(i+1)]';


            H = H * HAYATI(HAYATI_par(i,:));

            xi = adM(inv(g)) * adM(H) * xi_0;
        
        end

    end

    H = H * HAYATI(HAYATI_par(end,:));

    [ b, l, beta ] = POE2CPC_Tool( g \ H );

    CPC_par(n + 1, :) = [ b, l, beta ];


end