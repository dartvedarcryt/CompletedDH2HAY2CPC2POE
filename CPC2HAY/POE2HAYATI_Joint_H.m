function [ theta, a, alpha, beta, h ] = POE2HAYATI_Joint_H(xi)

    DELTA=10^(-12);


    w = reshape(xi(1:3), 3, 1);

    v = reshape(xi(4:6), 3, 1);


    if norm(w)~=0 

        if abs(w'*v)<DELTA 
            
            if (w(3) < 0.5)
                disp('weak w3')
            end

            h = 0;

            if (v(1) == 0) && (v(2) == 0)
                theta = -atan2(v(1), v(2));
            else
                theta = -atan(v(1)/v(2));
            end

            a = (v(1) * sin(theta) - v(2) * cos(theta)) / w(3);
            beta  = asin(w(1) * cos(theta) + w(2) * sin(theta));
            alpha = atan2((w(1) * sin(theta) - w(2) * cos(theta)),  w(3));


        else 

            h = w' * v;
            if (w(3) < 0.5)
                disp('weak w3')
            end
            
            v = v - w .* h;
   
            theta = -atan(v(1)/v(2));
            a = (v(1) * sin(theta) - v(2) * cos(theta)) / w(3);

            beta  = asin(w(1) * cos(theta) + w(2) * sin(theta));
            alpha = atan2((w(1) * sin(theta) - w(2) * cos(theta)),  w(3));
        end

    else
        if abs(v(3)-1)<DELTA
            alpha = 0;
            beta = 0;
        else
            beta = asin(v(1));
            alpha = -atan2(v(2),v(3));
        end

        theta = 0;
        a = 0;
        h = 0;
    end
end

























