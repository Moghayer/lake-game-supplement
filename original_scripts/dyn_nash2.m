%************************************************************************
% function dyn_nash(a_low,a_high,x_0,b,c,q,r,sw,n,plt)
% sw: 
%     1:payoff dominant  
%     2:conservative  
% 
% n: number of iterations
% 
% plt: 
%     1: R_t - R_{t+1} diagram
%     2: S_t - S_{t+1} diagram
%     3: T_t - T_{t+1} diagram
%     4: P_t - P_{t+1} diagram
%     5: x_t - x_{t+1} diagram
%     6: x_t - x_{t+1}, animation
%     7: Classification animation  
%     8: P - R diagram 
%***********************************************************************

% Note 2026: r scales the recycling term; the paper uses r = 1.
% case 8 plots plot(R,P) with labels P and R; use plot(P,R) to match them.
% Original version: S. Moghayer, 2013.

function dyn_nash2(a_low,a_high,x_0,b,c,q,r,sw,n,plt)
% sw ( 1:payoff dominant | 2:conservative ) in the case of a coordination game
l(1) = a_low;
l(2) = a_high;
x(1) = x_0;

for t = 1:1
    
    x11(t+1) = ( 2*l(1) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    x12(t+1) = ( l(1) + l(2) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    x21(t+1) = ( l(2) + l(1) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    x22(t+1) = ( 2*l(2) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    
    U(1,1) = log(l(1)) - c * x11(t+1)^2;
    U(1,2) = log(l(1)) - c * x12(t+1)^2;
    U(2,1) = log(l(2)) - c * x21(t+1)^2;
    U(2,2) = log(l(2)) - c * x22(t+1)^2;
    
    R(t) = U(1,1);
    S(t) = U(1,2);
    T(t) = U(2,1);
    P(t) = U(2,2);
    
    
    if (U(1,1) >= U(2,1))  &&  (U(2,2) >= U(1,2)) 
        nash1(t) = U(1,1);
        nash2(t) = U(2,2);
        switch sw
            
            case 1
                if U(1,1) >= U(2,2)
                    nash_se(t) = U(1,1);
                    a(t) = 2*l(1);
                    p_1(t) = l(1);
                    p_2(t) = l(1);
                else
                    a(t) = 2*l(2);
                    p_1(t) = l(2);
                    p_2(t) = l(2);
                    nash_se(t) = U(2,2);
                end
            case 2
                a(t) = 2*l(1);
                p_1(t) = l(1);
                p_2(t) = l(1);
                nash_se(t) = U(1,1);
        end
    
    elseif (U(1,1) >= U(2,1)) && (U(2,2) < U(1,2)) 
        
        a(t) = 2*l(1);
        p_1(t) = l(1);
        p_2(t) = l(1);
        nash1(t) = U(1,1);
        nash2(t) = NaN;
        nash_se(t) = U(1,1);
        
    elseif (U(2,2) >= U(1,2)) && (U(1,1) < U(2,1)) 
        
        a(t) = 2*l(2);
        p_1(t) = l(2);
        p_2(t) = l(2);
        nash1(t) = U(2,2);
        nash2(t) = NaN;
        nash_se(t) = U(2,2);
    
    elseif ((U(1,2) >= U(2,2)) && U(2,1) >= U(1,1)) 
        
        a(t) = l(1) + l(2);
        nash1(t) = U(1,2);
        nash2(t) = U(2,1);
        nash_se(t) = U(1,2);
   
    end
    
    x(t+1) = a(t) + (1-b)*x(t) + r*x(t)^q / (1+x(t)^q);
   
    clear U
end


for t = 2:n-1
    
    x11(t+1) = ( 2*l(1) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    x12(t+1) = ( l(1) + l(2) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    x21(t+1) = ( l(2) + l(1) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    x22(t+1) = ( 2*l(2) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    
    U(1,1) = log(l(1)) - c * x11(t+1)^2;
    U(1,2) = log(l(1)) - c * x12(t+1)^2;
    U(2,1) = log(l(2)) - c * x21(t+1)^2;
    U(2,2) = log(l(2)) - c * x22(t+1)^2;
    
    R(t) = U(1,1);
    S(t) = U(1,2);
    T(t) = U(2,1);
    P(t) = U(2,2);
    
    
    if (U(1,1) >= U(2,1))  &&  (U(2,2) >= U(1,2)) 
        nash1(t) = U(1,1);
        nash2(t) = U(2,2);
        switch sw
            
            case 1
                if U(1,1) >= U(2,2)
                    nash_se(t) = U(1,1);
                    a(t) = 2*l(1);
                    p_1(t) = l(1);
                    p_2(t) = l(1);
                else
                    a(t) = 2*l(2);
                    p_1(t) = l(2);
                    p_2(t) = l(2);
                    nash_se(t) = U(2,2);
                end
            case 2
                a(t) = 2*l(1);
                p_1(t) = l(1);
                p_2(t) = l(1);
                nash_se(t) = U(1,1);
        end
    
    elseif (U(1,1) >= U(2,1)) && (U(2,2) < U(1,2)) 
        
        a(t) = 2*l(1);
        p_1(t) = l(1);
        p_2(t) = l(1);
        nash1(t) = U(1,1);
        nash2(t) = NaN;
        nash_se(t) = U(1,1);
        
    elseif (U(2,2) >= U(1,2)) && (U(1,1) < U(2,1)) 
        
        a(t) = 2*l(2);
        p_1(t) = l(2);
        p_2(t) = l(2);
        nash1(t) = U(2,2);
        nash2(t) = NaN;
        nash_se(t) = U(2,2);
    
    elseif ((U(1,2) >= U(2,2)) && U(2,1) >= U(1,1)) 
        
        a(t) = l(1) + l(2);
        nash1(t) = U(1,2);
        nash2(t) = U(2,1);
        nash_se(t) = U(1,2);
   
    end
    
    
    x(t+1) = a(t) + (1-b)*x(t) + r*x(t)^q / (1+x(t)^q);
   
    clear U
end

switch plt
    case 1
        for j=1:n-2
            Rx(j) = R(j);
            Ry(j) = R(j+1);
        end
        plot(Rx,Ry,'LineWidth',2)
        xlabel('R_{t}')
        ylabel('R_{t+1}')
    case 2
        for j=1:n-2
            Sx(j) = S(j);
            Sy(j) = S(j+1);
        end
        plot(Sx,Sy,'LineWidth',2)
        xlabel('S_{t}')
        ylabel('S_{t+1}')
    case 3        
        for j=1:n-2
            Tx(j) = T(j);
            Ty(j) = T(j+1);
        end
        plot(Tx,Ty,'LineWidth',2)
        xlabel('T_{t}')
        ylabel('T_{t+1}')
    case 4        
        for j=1:n-2
            Px(j) = P(j);
            Py(j) = P(j+1);
        end
        plot(Px,Py,'LineWidth',2)
        xlabel('P_{t}')
        ylabel('P_{t+1}')
    case 5
        for j=1:n-1
            xx(j) = x(j);
            xy(j) = x(j+1);
        end
        plot(xx,xy,'LineWidth',2)
        xlabel('x_{t}')
        ylabel('x_{t+1}')
        
    case 6
        xx=[x(1)];
        xy=[x(2)];
        for j=1:n-2
            xx = [xx x(j+1)];
            xy = [xy x(j+2)];
            plot(xx,xy,'LineWidth',2)
            MM(j) = getframe;
       end
       movie(MM,1,0.7)
    case 7
        
        R1 = (R-S)./(T-S);
        P1 = (P-S)./(T-S);
        
        xxx=linspace(-1,2,1000);
        xxxx=linspace(-1,2,1000);
       
        yyy=xxx;
        
        plot(xxx,yyy,'--k','LineWidth',1)
        hold on
        
        plot(xxx-xxx+1,xxx,'--k','LineWidth',1)
        hold on
        
        plot(xxx,xxx-xxx+1,'--k','LineWidth',1)
        hold on  
        
        plot(xxxx-xxxx,xxxx,'k','LineWidth',1)
        hold on
        
        plot(xxxx,xxxx-xxxx,'k','LineWidth',1)
        hold on
        
        text(-0.7,1.5,'Harmony','FontSize',12)
        hold on
        
        text(0.3,1.5,'Stag hunt','FontSize',12)
        hold on
        
        text(-0.7,0.5,'Chicken','FontSize',12)
        hold on
        
        text(-0.7,-0.2,'Leader','FontSize',12)
        hold on
        
        text(0.25,0.6,'PD','FontSize',12)
        hold on
        
        figure(1) 
        numframes=length(R1); 
        A=moviein(numframes); % create the movie matrix 
        set(gca,'NextPlot','replacechildren') 
        axis equal % fix the axes  
        
        for j=1:length(R1)
            plot(P1(j),R1(j),'bo','MarkerSize',10);
            xlabel('P');
            ylabel('R');
            set(gca,'YTick',[0 1]);
            set(gca,'XTick',[0 1]);
            axis on;
            box off
            %M(j) = getframe;
            A(:,j)=getframe;
       end
      % movie(M,1,0.7)
       movie(A,10,3) % Play the MATLAB movie
       save movie.mat A % save the MATLAB movie to a file 
       mpgwrite(A,jet,'movie.mpg'); % Convert the movie to MPEG format 
 % Notice the MPEG file is about a quarter of the size of the MATLAB movie file 
       unix('mpeg_play movie.mpg') % Play the MPEG movie
       
%         plot(P1,R1,'*r','MarkerSize',10)
%         xlabel('P')
%         ylabel('R')
%         set(gca,'YTick',[0 1])
%         set(gca,'XTick',[0 1])
%         axis on
    case 8
        
        plot(R,P,'LineWidth',2)
        xlabel('P')
        ylabel('R')
        
        
        
end
        
        

end
 

  
