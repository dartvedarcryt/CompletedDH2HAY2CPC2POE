function H = HAYATI(params)

    theta = params(1);
    d = params(2);
    alpha = params(3);
    a = params(4);
    beta = params(5);
    b = params(6);

%     H = Rot_z_4(theta) * Trans_l([a b d]) * Rot_x_4(alpha) * Rot_y_4(beta);
    H = Rot_z_4(theta) * Trans_l([a 0 d]) * Rot_x_4(alpha) * Rot_y_4(beta) * Trans_l([0 b 0]);

end