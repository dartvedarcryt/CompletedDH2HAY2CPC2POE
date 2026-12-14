function H_inv = invSE3(H)
    H_inv = [  H(1:3,1:3)', -H(1:3,1:3)' * H(1:3, 4);
                      0       0        0   ,   1     ];

end