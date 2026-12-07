%BIF  Normalised stage game (P, R) as the stock x varies.
% Revised 2026: names R and P aligned with dyn_nash*.m (R = both low,
% P = both high). The original had them swapped, together with swapped plot
% axes, so the original figure was correct. r scales recycling (paper: r = 1).
% Original version: S. Moghayer, 2013.
function bif(a_low,a_high,b,c,q,r,plt)

close all


x = linspace(-10,10,1000); 
g = (1-b).*x + r .* (x.^q) ./(1+x.^q);  

R = log(a_low)  - c .* (2*a_low + g).^2;          % both low
S = log(a_low)  - c .* (a_low + a_high + g).^2;   % own low, other high
T = log(a_high) - c .* (a_low + a_high + g).^2;   % own high, other low
P = log(a_high) - c .* (2*a_high + g).^2;         % both high

R1 = (R-S)./(T-S); 
P1 = (P-S)./(T-S);

switch plt
    case 1 
        plot(P,R,'LineWidth',2)
        xlabel('P')
        ylabel('R')
    case 2
        plot(P1,R1,'LineWidth',2)     % a straight line: R1 + P1 is constant (Result 1)
        xlabel('P (normalised)')
        ylabel('R (normalised)')
end

end
 