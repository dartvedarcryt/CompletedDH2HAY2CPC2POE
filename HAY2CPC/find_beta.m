function beta = find_beta(R)

    R_trace = trace(R);
    
    cos_q = (R_trace - 1) / 2;
    
    sin_q_sign = sign(R(2,1));
    
    sin_q = sqrt(1 - cos_q^2) * sin_q_sign;
    
    beta = atan2(sin_q, cos_q);

%     beta = atan2(-R(1,2), R(2,1))

end