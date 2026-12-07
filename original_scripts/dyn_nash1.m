%************************************************************************
% function dyn_nash(a_low,a_high,x_0,b,c,q,r,sw,n,plt)
% sw: 
%     1:payoff dominant  
%     2:conservative  
% 
% n: number of iterations
% 
% plt: 
%     1: R, S, T, P 
%     2: state and loading 
%     3: 1&2 in one graph  
%     4: lake response functions and level of predetermined loadings
%
% r scales the recycling term; the paper uses r = 1.
% Revised 2026: plt = 4 now draws the TOTAL loads 2*a_low, a_low + a_high
% and 2*a_high that reach the lake (the original drew a_low and a_high).
% Original version: S. Moghayer, 2013.
%***********************************************************************

function dyn_nash1(a_low,a_high,x_0,b,c,q,r,sw,n,plt)

close all

l(1) = a_low;
l(2) = a_high;
x(1) = x_0;

for t = 1:n-1
    
    x11(t+1) = ( 2*l(1) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    x12(t+1) = ( l(1) + l(2) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    x21(t+1) = ( l(2) + l(1) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    x22(t+1) = ( 2*l(2) + (1-b) * x(t) + r*x(t)^q / (1 + x(t)^q) );
    
    U(1,1) = log(l(1)) - c * x11(t+1)^2;
    U(1,2) = log(l(1)) - c * x12(t+1)^2;
    U(2,1) = log(l(2)) - c * x21(t+1)^2;
    U(2,2) = log(l(2)) - c * x22(t+1)^2;
    
    U11(t) = U(1,1);
    U12(t) = U(1,2);
    U21(t) = U(2,1);
    U22(t) = U(2,2);
    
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
%     switch plt
%         case 4
%             plot(x(t),x(t+1),'.k','MarkerSize',12)
%             hold on
%     end
    clear U
end

t = 1:n-1;
switch plt
    
    case 1
 
 plot(t,U11,'hg','MarkerSize',12)
 hold on
 plot(t,U12,'oc','MarkerSize',12)
 hold on
 plot(t,U21,'sb','MarkerSize',12)
 hold on
 plot(t,U22,'^k','MarkerSize',12)
 hold on
 plot(t,U11,'g',t,U12,'c',t,U21,'b',t,U22,'k')
 hold on
 plot(t,U11,'g',t,U12,'c',t,U21,'b',t,U22,'k')
 legend('R:Low-Low','S:Low-High','T:High-Low','P:High-High')
 hold on
 
 plot(t,nash1,'.r','MarkerSize',18)
 hold on
 plot(t,nash2,'.r','MarkerSize',18)
 xlabel('t','FontSize',20)
 ylabel('\pi','FontSize',20)
 
    case 2
 
  x = x(1:n-1);
 plot(t,x,'k','LineWidth',2)
 hold on
 
 plot(t,a,'b','LineWidth',2)
 
 xlabel('t','FontSize',15)
 %ylabel('u','FontSize',15)
 
 legend('state','loading')
  
    case 3
 
 plot(t,U11,'pg','MarkerSize',12)
 hold on
 plot(t,U12,'oc','MarkerSize',12)
 hold on
 plot(t,U21,'sb','MarkerSize',12)
 hold on
 plot(t,U22,'^k','MarkerSize',12)
 hold on
 plot(t,U11,'g',t,U12,'c',t,U21,'b',t,U22,'k')
 hold on
 
 plot(t,nash1,'.r','MarkerSize',12)
 hold on
 plot(t,nash2,'.r','MarkerSize',12)
 hold on
 
 
  
 x = x(1:n-1);
 plot(t,x,'k','LineWidth',2)
 hold on
 
 plot(t,a,'b','LineWidth',2)
 
 legend('actual state','aggregate action')
 xlabel('t','FontSize',15)
 %ylabel('u','FontSize',15)
 
%    case 4
%  x = x(1:n-1);      
%  xt = a + (1-b).*x + r.*x.^q ./ (1+x.^q);
%  plot(x,xt,'k','LineWidth',2)
    case 4
  x5 = linspace(0,2,1000);
  y5 = b.*x5 - r.*x5.^q ./(1+x5.^q);
  plot(x5,y5,'b','LineWidth',2)
  hold on
  plot(x5,2*a_low-x5+x5,'g','LineWidth',2);
  text(0.05,2*a_low+0.05,'Both low','FontSize',11)
  plot(x5,a_low+a_high-x5+x5,'m','LineWidth',2);
  text(0.05,a_low+a_high+0.05,'One low, one high','FontSize',11)
  plot(x5,2*a_high-x5+x5,'r','LineWidth',2);
  text(0.05,2*a_high+0.05,'Both high','FontSize',11)
  xlabel('x (stock)'); ylabel('total load')
  axis([0 2 0 2])
       
 
end
 

  
