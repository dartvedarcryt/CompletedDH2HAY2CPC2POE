function g = fkCPC_H (CPC_par, h_par, H_base, H_tool, q, JointType)
%fkDH Forward kinematic using DH parameters with helical joints
%
%   g = fkDH (DH_par, h_par, H_base, H_tool, q, JointType, ModelVersion)
%   DH_par:         DH parameters, n x 4
%   h_par:          h parameters, n x 1
%   H_base:         Homogeneous transformation from base frame to first
%                   link frame
%   H_tool:         Homogeneous transformation from last link frame to tool
%                   frame
%   q:              Joint variables, n x 1
%   JointType:      'R'-revolute joint
%                   'P'-prismatic joint
%   ModelVersion:   'std'-standard version
%                   'mdf'-modified version
%   g:              Homogeneous transformation, 4 x 4
    
    
    n = size(CPC_par, 1);
    
    g = H_base;
    
    for i = 1 : n
    
        if JointType(i)=='R' % revolute joint
        
            g = g * Rot_z_4(q(i)) * CPC(CPC_par(i,:));
        
        elseif JointType(i)=='H' % helical joint
        
            g = g * Rot_z_4(q(i)) * Trans_l([0 0 q(i) * h_par(i)]) * CPC(CPC_par(i,:));
        
        elseif JointType(i)=='P' % helical joint

            g = g * Trans_l([0 0 q(i)]) * CPC(CPC_par(i,:));
        else
        
         error('Illegal Joint Type.')
        
        end
    
    end
    
    g = g * H_tool;
end