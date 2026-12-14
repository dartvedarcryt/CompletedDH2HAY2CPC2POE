function J = D_matrix(b)

    de = b(3) + 1;
    x = b(1);
    y = b(2);
    z = b(3);

    J = [ x*y/de, (y^2 + z^2 + z) / de;
          - (x^2 + z^2 + z) / de, -x*y/de;
          y, -x];
    
end