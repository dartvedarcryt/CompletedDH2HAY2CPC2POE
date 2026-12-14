function H = Rot_z_4(theta)
    H = [  cos(theta) -sin(theta) 0 0;
           sin(theta) cos(theta) 0 0;
           0 0 1 0;
           0 0 0 1];
end