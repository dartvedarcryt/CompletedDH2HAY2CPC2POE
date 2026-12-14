function g = fkHAYATI_H(HAYATI_par, h_par, H_base, H_tool, q, JointType)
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

        n = size(HAYATI_par,1);
        
        g = H_base;

        for i = 1 : n
        
            if JointType(i)=='R' % revolute joint
            
                g = g * HAYATI(HAYATI_par(i,:) + [ q(i), 0, 0, 0, 0, 0 ]);
            
            elseif JointType(i)=='P' % prismatic joint
            
                g = g * HAYATI(HAYATI_par(i,:) + [ 0, q(i), 0, 0, 0, 0 ]);
            
            elseif JointType(i)=='H' % helical joint
            
%                 g = g * HAYATI(HAYATI_par(i,:) + [ q(i), h_par(i) * q(i), 0, 0, 0, 0 ]);
                g = g * HAYATI(HAYATI_par(i,:) + [ q(i), h_par(i) * q(i), 0, 0, 0, 0 ]);
            
            else
                
                error('Illegal Joint Type.')
            
            end
            
        end

        g = g * H_tool;
end