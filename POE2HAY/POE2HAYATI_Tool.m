function [ theta, d, alpha, a, beta, b ] = POE2HAYATI_Tool(g)
%POE2DH_Tool Conversion from an initial twist to DH parameters
%   
%   g:      Homogeneous transformation representing the intitial state of the
%   robot, 4 x 4
%   theta1, d1, alpha1, a1, theta2, d2:   Associated DH parameters

    DELTA=10^(-12);

    r = g(1:3, 1:3);

    theta = atan(-r(1,2)/r(2,2));
    alpha = asin(r(3,2));
    beta = atan(-r(3,1)/r(3,3));

%     JJJ = [cos(theta), -cos(alpha)*sin(theta), sin(beta)*cos(theta) + cos(beta)*sin(alpha)*sin(theta); sin(theta), cos(alpha)*cos(theta), sin(beta)*sin(theta) - cos(beta)*sin(alpha)*cos(theta); 0, sin(alpha), cos(alpha)*cos(beta)];
    JJJ = [cos(theta), -cos(alpha)*sin(theta), 0; sin(theta), cos(alpha)*cos(theta), 0; 0, sin(alpha), 1];

    ABD = JJJ \ g(1:3,4);
    a = ABD(1);
    b = ABD(2);
    d = ABD(3);
    
    T_check = Rot_z_4(theta) * Trans_l([a 0 d]) * Rot_x_4(alpha) * Rot_y_4(beta) * Trans_l([0 b 0]);
    
%     RRR = [ cos(theta), -sin(theta); sin(theta), cos(theta) ];
% 
%     par = RRR' * g(1:2,4);

%     a = par(1);
%     b = par(2);
%     d = g(3,4);

%     T_check = Rot_z_4(theta) * Trans_l([a b d]) * Rot_x_4(alpha) * Rot_y_4(beta);
    
    if (norm(g(1:3,4) - T_check(1:3,4)) >  DELTA)
        disp(["error in tool HT matrix dist:", norm(g(1:3,4) - T_check(1:3,4)), "rad" ])
    end

    if ( norm(g(1:3,1:3) - T_check(1:3,1:3),'fro') >  DELTA)
        disp(["error in tool HT matrix orient:", norm(g(1:3,1:3) - T_check(1:3,1:3),'fro') , " rad" ])
    end
    
end