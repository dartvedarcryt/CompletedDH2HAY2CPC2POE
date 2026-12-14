function g = fkCPC_H (CPC_par, h_par, H_base, H_tool, q, JointType)
  
    n = size(CPC_par, 1);
    
    g = H_base;
    
    for i = 1 : n
    
        if JointType(i)=='R' % revolute joint
        
            g = g * Rot_z_4(q(i)) * CPC(CPC_par(i,:));
        
        elseif JointType(i)=='H' % helical joint
        
            g = g * Rot_z_4(q(i)) * Trans_l([0 0 q(i) * h_par(i)]) * CPC(CPC_par(i,:));
        
        elseif JointType(i)=='P' % prismatic joint
        
            g = g * Trans_l([0 0 q(i)]) * CPC(CPC_par(i,:));
        
        end
    
    end
    
    g = g * H_tool;
end