function [theta, d, alpha, a, h] = POE2DH_Joint_H(xi)

    DELTA=10^(-12);

    w=reshape(xi(1:3),3,1);

    v=reshape(xi(4:6),3,1);

    if abs(norm(w)-1) > DELTA

        error('w should be normalized to a unit vector.')

    end

    if norm(w)~=0

        if abs(w'*v) < DELTA 

            h=0;

            if abs(w(3)-1)<DELTA || abs(w(3)+1)<DELTA
                
                alpha=acos(w(3));
                a = sqrt(v(1)^2+v(2)^2);
                theta = atan2(v(1)/w(3),-v(2)/w(3));
                d = 0;

            else

                theta = -atan(w(1)/w(2));
                alpha = atan2( (w(1) * sin(theta) - w(2) * cos(theta)), w(3));

                if (abs(sin(alpha) - 1) < DELTA || abs(sin(alpha) + 1) < DELTA)
                    
                    if abs(w(1) - 1) < DELTA || abs(w(1) + 1) < DELTA
                        
                        G = [ -w(3)*cos(theta), w(1); w(2) * cos(theta) - w(1) * sin(theta), 0 ];
                        AD = G \ [ v(2); v(3) ];
                        a = AD(1);
                        d = AD(2);
                    
                    else

                        G = [ w(3) * sin(theta), -w(2); w(2) * cos(theta) - w(1) * sin(theta), 0 ];
                        AD = G \ [ v(1); v(3) ];
                        a = AD(1);
                        d = AD(2);

                    end

                else

                    G = [ w(3) * sin(theta), -w(2); -w(3)*cos(theta), w(1) ];
                    AD = G \ [ v(1); v(2) ];
                    a = AD(1);
                    d = AD(2);

                end
                

            end

        else %helical joint

            alpha=acos(w(3));    

            if abs(w(3)-1)<DELTA || abs(w(3)+1)<DELTA %w(3)==1 or w(3)==-1 

                a = sqrt(v(1)^2+v(2)^2);

                theta = atan2(v(1)/w(3),-v(2)/w(3));

                d = 0;

                h = w(3) * v(3);

            else
                %comment these lines between if don't comform to the rule
                %of ensuring a>=0
                h = dot(w, v);
                v = v - h .* w; 

                theta = -atan(w(1)/w(2));
                alpha = atan2( (w(1) * sin(theta) - w(2) * cos(theta)), w(3));

                if (abs(sin(alpha) - 1) < DELTA || abs(sin(alpha) + 1) < DELTA)
                    
                    if abs(w(1) - 1) < DELTA || abs(w(1) + 1) < DELTA
                        
                        G = [ -w(3)*cos(theta), w(1); w(2) * cos(theta) - w(1) * sin(theta), 0 ];
                        AD = G \ [ v(2); v(3) ];
                        a = AD(1);
                        d = AD(2);
                    
                    else

                        G = [ w(3) * sin(theta), -w(2); w(2) * cos(theta) - w(1) * sin(theta), 0 ];
                        AD = G \ [ v(1); v(3) ];
                        a = AD(1);
                        d = AD(2);

                    end

                else

                    G = [ w(3) * sin(theta), -w(2); -w(3)*cos(theta), w(1) ];
                    AD = G \ [ v(1); v(2) ];
                    a = AD(1);
                    d = AD(2);

                end

            end

        end

    else %prismatic joint

        alpha=acos(v(3));

        if abs(v(3)-1)<DELTA || abs(v(3)+1)<DELTA  %v(3)==1 or v(3)==-1

            theta = 0;

        else

            theta = atan2(v(1)/sin(alpha),-v(2)/sin(alpha));

        end

        a=0;

        d=0;

        h=0;

    end

end