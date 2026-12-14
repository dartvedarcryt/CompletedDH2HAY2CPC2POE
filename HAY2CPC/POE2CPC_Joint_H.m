function [ b, l, beta, h ] = POE2CPC_Joint_H(xi)


    DELTA=10^(-12); 

    w = reshape(xi(1:3),3,1);

    v = reshape(xi(4:6),3,1);

    l = zeros(3,1);


    if norm(w)~=0 %revolute joint or helical joint
    
        if abs(w'*v) < DELTA %revolute joint
        
            h = 0;

            b = w;

            D = D_matrix(b);
%             D_or = D;
        
            if ( max(abs(b)) == abs(b(1)) )
                D = D(2:3, :);
                l = [ D \ v(2:3); 0 ];
    
            elseif ( max(abs(b)) == abs(b(2)) )
    
                D = [ D(1, :); D(3, :) ];
                l = [ D \ [ v(1); v(3) ]; 0 ];
            else
                D = D(1:2, :);
                l = [ D \ v(1:2); 0 ];
            end
            
%             err = v - D_or * l(1:2);

%             if (norm(err) > DELTA)
%                 disp(['error: ', norm(err), "  in D inversion for ", iter, " link "]);
%             end
        
            beta = 0;



        else %helical joint

            h = w' * v;
            
            b = w;

            v_n = v - w .* h;


            
            D = D_matrix(b);

            
            if ( max(abs(b)) == abs(b(1)) )
                D = D(2:3, :);
                l = [ D \ v_n(2:3); 0 ];
            
            elseif ( max(abs(b)) == abs(b(2)) )           
                D = [ D(1, :); D(3, :) ];
                l = [ D \ [ v_n(1); v_n(3) ]; 0 ];
            
            else
                D = D(1:2, :);
                l = [ D \ v_n(1:2); 0 ];
            end

            
            beta = 0;

        end

    elseif(norm(w)==0)
%         if abs(norm(v)-1)>DELTA
%             error('v should be normalized to a unit vector for prismatic joint.')
%         end
        b = v;
        l = zeros(3,1);
        beta = 0;
        h = 0;

%     else
%         error('unknown joint type - inspect the input data')
    end

    b = reshape(b, 1, 3);
    l = reshape(l, 1, 3);
    
end