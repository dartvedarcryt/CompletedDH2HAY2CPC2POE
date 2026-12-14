function [ CPC_par ] = HAY2CPC(HAY_par, H_base, H_tool)

    n = size(HAY_par,1);

    CPC_par = zeros(n+1,7);

    H = H_base;

    CPC_par(1,:) = H2CPC(H);
    CPC(CPC_par(1,:));

    for i = 1 : (n-1)
        
        H = HAYATI(HAY_par(i,:));
        CPC_par(i+1,:) = H2CPC(H);
        CPC(CPC_par(i+1,:));
    end


    H = HAYATI(HAY_par(n,:)) * H_tool;
    CPC_par(n+1,:) = H2CPC(H);
    CPC(CPC_par(n+1,:));
    
end