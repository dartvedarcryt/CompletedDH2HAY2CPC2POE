function H = CPC(params)

    b = reshape(params(1:3), 1, 3);
    l = reshape(params(4:6), 1, 3);
    theta = params(end);
    
    R = R_mat_4(b);
    Rot_z = Rot_z_4(theta);

    R_final = Trans_l(l);
    
    H = R * Rot_z * R_final;
end