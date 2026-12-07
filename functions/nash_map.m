function [s_next, a] = nash_map(s_prev, cbar, b, q, coop, r)
%NASH_MAP  Equilibrium lake dynamics with a continuous application rate.
%   [s_next, a] = NASH_MAP(s_prev, cbar, b, q) returns the stock
%   s_t = phi(s_{t-1}) and the application rate a of each farmer in the
%   unique Nash equilibrium of the stage game, equation (5):
%     a  = ( sqrt(g^2 + 4*cbar) - g )/4,   s_t = ( g + sqrt(g^2 + 4*cbar) )/2,
%   with g = g(s_{t-1}) and cbar = 1/c.
%   With coop = true the farmers maximise the sum of their payoffs in each
%   season; then 4*cbar is replaced by 2*cbar (Result 3).
%   Works element-wise on vectors s_prev.
if nargin < 5, coop = false; end
if nargin < 6, r = 1; end
g = lake_g(s_prev, b, q, r);
if coop, m = 2; else, m = 4; end
s_next = (g + sqrt(g.^2 + m*cbar))/2;
a = (s_next - g)/2;
end
