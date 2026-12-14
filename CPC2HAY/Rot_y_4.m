function H = Rot_y_4(theta)


    H = [  cos(theta), 0, sin(theta), 0;
               0,      1,      0,     0;
          -sin(theta), 0, cos(theta), 0;
              0,       0,      0,     1 ];


end