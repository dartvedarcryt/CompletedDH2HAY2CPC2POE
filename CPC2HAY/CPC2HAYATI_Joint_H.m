function [ theta, a, alpha, beta, h ] = CPC2HAYATI_Joint_H(xi)

    DELTA=10^(-12);

%     disp("HAYATI tranform begins")

%     xi;

    w = reshape(xi(1:3), 3, 1);

    v = reshape(xi(4:6), 3, 1);

%     if abs(norm(w)-1)>DELTA
% 
%         error('w should be normalized to a unit vector.')
% 
%     end

    if norm(w)~=0 %revolute joint or helical joint
%         abs(w'*v);
        if abs(w'*v)<DELTA %revolute joint
            
            if (w(3) < 0.5)
                disp('weak w3')
            end

            h = 0;

%             theta = atan2(-v(1), v(2));
%             
%             a = (v(1) + v(2) + v(3)) / ( w(3)*sin(theta) - w(3)*cos(theta) + w(2)*cos(theta) - w(1)*sin(theta) );
%             if  abs(v(2)) > DELTA
            if (v(1) == 0) && (v(2) == 0)
                theta = -atan2(v(1), v(2));
            else
                theta = -atan(v(1)/v(2));
            end
            % else
%                 theta = -1/atan(v(2)/v(1));
%             end
            a = (v(1) * sin(theta) - v(2) * cos(theta)) / w(3);

%             alpha = atan2( w(1)*cos(theta) - w(2)*sin(theta), w(3) );
%             alpha = atan2((w(1) * sin(theta) - w(2) * cos(theta)),  w(3));
% 
%             beta = atan2( cos(alpha) * ( w(1)*sin(theta) + w(2)*cos(theta) ) , w(3));
%             beta_1  = asin(w(1) * cos(theta) + w(2) * sin(theta));
            beta  = asin(w(1) * cos(theta) + w(2) * sin(theta));
%             alpha_1 = atan2((w(1) * sin(theta) - w(2) * cos(theta)) / cos(beta_1),  w(3) / cos(beta_1))
            alpha = atan2((w(1) * sin(theta) - w(2) * cos(theta)),  w(3));


        else %helical joint

            h = w' * v;
            if (w(3) < 0.5)
                disp('weak w3')
            end
            
            v = v - w .* h;
            w' * v;

            % old variant %
% 
%             theta = atan2(v(1), v(2))
%             
%             a = (v(1) + v(2) + v(3)) / ( w(3)*sin(theta) - w(3)*cos(theta) + w(2)*cos(theta) - w(1)*sin(theta) )
%             a = sqrt(v(1)^2 + v(2)^2) / sqrt(w(3)^2)
%             a = (v(1) * sin(theta) - v(2) * cos(theta)) / w(3)
%             
% 
%             alpha = atan2( w(1)*cos(theta) - w(2)*sin(theta), w(3) )
%             alpha = atan2( v(3), v(1) * sin(theta) - v(2) * cos(theta))
% 
%             
%             beta = atan2( cos(alpha) * ( w(1)*cos(theta) + w(2)*sin(theta) ) , w(3))
% 
%             beta = -asin(w(1)*cos(theta) + w(2)*sin(theta))

%             alpha = acos(w(3)/ cos(beta))
% 
%             % new variant %
% 
%             a = sqrt(v(1)^2 + v(2)^2) / sqrt(w(3)^2)
%             theta = atan2(- a * w(3) * v(1), a * w(3) * v(2))
%             
%             int_mat = [ cos(theta), sin(theta); sin(theta), -cos(theta) ] * [ w(1); w(2) ];
%             
%             beta = asin(int_mat(1));
%             alpha = atan2(-v(3)) 


            %%% one more %%%
            
%             a_1 =  sqrt(v(1)^2 + v(2)^2) / sqrt(w(3)^2)
%             a_2 = -sqrt(v(1)^2 + v(2)^2) / sqrt(w(3)^2)

%             theta_1 = atan2( w(3) * v(1), -w(3) * v(2))
%             theta_2 = atan2( w(3) * v(1) * a_2, -w(3) * v(2) * a_2)

%             theta_1 = -atan2( v(1), v(2));
            theta = -atan(v(1)/v(2));
%             a_2 =  -sqrt(v(1)^2 + v(2)^2) / sqrt(w(3)^2);
            a = (v(1) * sin(theta) - v(2) * cos(theta)) / w(3);
%             dif_a = a_1 - a_2

%             aaa1 = (v(1) + v(2) + v(3))/ ( w(3)*sin(theta_1) - w(3)*cos(theta_1) + w(2)*cos(theta_1) - w(1)*sin(theta_1) )
%             aaa2 = (v(1) + v(2) + v(3))/ ( w(3)*sin(theta_2) - w(3)*cos(theta_2) + w(2)*cos(theta_2) - w(1)*sin(theta_2) )
% 
%             exp_1 = - v(3) / ( w(1) * sin(theta_1) - w(2) * cos(theta_1) );
%             exp_2 = - v(3) / ( w(1) * sin(theta_2) - w(2) * cos(theta_2) );


%             theta = theta_1;

            beta  = asin(w(1) * cos(theta) + w(2) * sin(theta));
%             alpha_1 = atan2((w(1) * sin(theta) - w(2) * cos(theta)) / cos(beta_1),  w(3) / cos(beta_1))
            alpha = atan2((w(1) * sin(theta) - w(2) * cos(theta)),  w(3));



%             theta = theta_2;
% 
%             beta_2  = asin(w(1)*cos(theta) + w(2)*sin(theta));
%             alpha_2 = atan2(  (w(1) * sin(theta) - w(2) * cos(theta) ) / cos(beta_2)   ,  w(3) / cos(beta_2)   );
% 
%             EEE1 = - v(3) / w(3) / tan(alpha_1);
%             EEE2 = - v(3) / w(3) / tan(alpha_2);
% % 
%             exp_a_1 = - v(3) / ( sin(alpha_1) * cos(beta_1) );
%             exp_a_2 = - v(3) / ( sin(alpha_2) * cos(beta_2) );
  
%             if (exp_a_1 >= 0)
%                 alpha = alpha_1;
%                 beta = beta_1;
%                 theta = theta_1;
%                 a = a_1;

%             elseif (exp_a_2 <= 0)
%                 alpha = alpha_2
%                 beta = beta_2
%                 theta = theta_2
%                 a = a_2
            
%             else
%                 disp('significant error in conversion')
%             end

%             a = sqrt(v(1)^2 + v(2)^2) / sqrt(w(3)^2)
            

            

        end

    else
%         disp('Prism joint is not ready for now')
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

%     disp("HAYATI tranform ends")
end

























