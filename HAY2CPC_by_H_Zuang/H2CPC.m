function CPC_par = H2CPC(H)

    R_b = H(1:3,1:3);
    p_b = H(1:3,4);

    b = R_b(1:3,3)';

    R = R_mat_4(b');
    R = R(1:3,1:3);

    RR = R' * R_b;
    beta = atan2(RR(2,1),RR(2,2));
    
    Rz = Rot_z_4(-beta);
    Rz = Rz(1:3,1:3);

    l = Rz * R' * p_b;


    CPC_par = [ b, l', beta ];
    
end