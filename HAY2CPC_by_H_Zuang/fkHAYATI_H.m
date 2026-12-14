function g = fkHAYATI_H(HAYATI_par, h_par, H_base, H_tool, q, JointType)

        n = size(HAYATI_par,1);
        
        g = H_base;

        for i = 1 : n
        
            if JointType(i)=='R' % revolute joint
            
                g = g * HAYATI(HAYATI_par(i,:) + [ q(i), 0, 0, 0, 0, 0 ]);
            
            elseif JointType(i)=='P' % prismatic joint
            
                g = g * HAYATI(HAYATI_par(i,:) + [ 0, q(i), 0, 0, 0, 0 ]);
            
            elseif JointType(i)=='H' % helical joint
         
                g = g * HAYATI(HAYATI_par(i,:) + [ q(i), h_par(i) * q(i), 0, 0, 0, 0 ]);
            
            else
                
                error('Illegal Joint Type.')
            
            end
            
        end

        g = g * H_tool;
end