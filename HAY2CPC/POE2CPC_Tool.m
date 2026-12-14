function [ b, l, beta ] = POE2CPC_Tool(g)

    DELTA=10^(-12);
    
    R = g(1:3,1:3);

    b = R(1:3,3)';

    R_mat = R_mat_4(b);

    R_beta = R_mat(1:3,1:3)' * g(1:3, 1:3);


    beta = find_beta(R_beta);

    if ( norm(Rot_z_4(beta) - [ R_beta, zeros(3,1); 0 0 0 1 ], 'fro' ) > 2*DELTA)
        disp('error in beta angle search')
    end

    R_global = R_mat * Rot_z_4(beta);
    R_global_inverse = invSE3(R_global);
    find_l = R_global_inverse * g;
    l = find_l(1:3,4)';

end