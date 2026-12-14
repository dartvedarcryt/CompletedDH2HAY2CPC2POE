function [ POE_par ] = HAYATI2POE( Hayati_par, h_par, H_base, H_tool, JointType)


    n = size(Hayati_par,1);

    POE_par = zeros(6,n+1);

    H = H_base;

    if JointType(1)=='R'

        POE_par(:,1)=adM(H)*[0;0;1;0;0;0];

    elseif JointType(1)=='P'

        POE_par(:,1)= adM(H)*[0;0;0;0;0;1];

    elseif JointType(1)=='H'

        POE_par(:,1)=adM(H)*[0;0;1;0;0;h_par(1)];

    else

        error('Illegal Joint Type.')

    end

    for i = 1 : (n-1)

        H = H * HAYATI(Hayati_par(i,:));

        if JointType(i+1)=='R'  %revolute joint

            POE_par(:,i+1) = adM(H) * [0;0;1;0;0;0];

        elseif JointType(i+1)=='P'  %prismatic joint

            POE_par(:,i+1)=adM(H) * [0;0;0;0;0;1];

        elseif JointType(i+1)=='H'  %helical joint

            POE_par(:,i+1)=adM(H)*[0;0;1;0;0;h_par(i+1)];

        else

            error('Illegal Joint Type.')

        end

    end

    H = H * HAYATI(Hayati_par(n,:)) * H_tool;

    POE_par(:,n+1)=vlog(H);
end