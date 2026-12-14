function w_theta = skew_logSO3(R)
    
    delta = 1e-18;

    if (norm(R - eye(3),'fro') <= delta)
        theta = 0;
        w = [ 0 0 1 ]';
        w_theta = theta .* w;

    elseif (abs(trace(R) + 1) <= delta )
        theta = pi;
        gg = max(R(1,1),R(2,2),R(3,3));

        if gg == R(3,3)
        
            w = 1 / sqrt(2 * (1 + gg)) .* ( R(1:3,3) + [ 0 0 1]');

        elseif gg == R(2,2)

            w = 1 / sqrt(2 * (1 + gg)) .* ( R(1:3,2) + [ 0 1 0]');

        elseif gg == R(1,1)

            w = 1 / sqrt(2 * (1 + gg)) .* ( R(1:3,1) + [ 1 0 0]');

        end
        w_theta = theta .* w;

    else
        
        theta = acos(0.5 * (trace(R) - 1) );

        sk = 1 / 2 / sin(theta) * (R - R');

        w = [ -sk(2,3); sk(1,3); -sk(1,2) ];

        w_theta = theta .* w;

    end

end