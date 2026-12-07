function [ss, stable, a] = steady_states(cbar, b, q, coop, smax, r)
%STEADY_STATES  Steady states of the equilibrium map phi and their stability.
%   [ss, stable, a] = STEADY_STATES(cbar, b, q) returns all steady states
%   s = phi(s) on (0, smax], a logical vector that marks the stable ones
%   (|phi'(s)| < 1) and the equilibrium application rate at each.
%   Steady states solve cbar = h(s) = s*(b*s - s^q/(1+s^q)), equation (6).
if nargin < 4, coop = false; end
if nargin < 5, smax = 5; end
if nargin < 6, r = 1; end
f  = @(s) nash_map(s, cbar, b, q, coop, r) - s;
sg = linspace(1e-6, smax, 20001);
fv = f(sg);
idx = find(fv(1:end-1).*fv(2:end) < 0);
ss = zeros(1, numel(idx)); stable = false(1, numel(idx)); a = ss;
h = 1e-6;
for i = 1:numel(idx)
    ss(i) = fzero(f, [sg(idx(i)) sg(idx(i)+1)]);
    dphi = (nash_map(ss(i)+h, cbar, b, q, coop, r) - ...
            nash_map(ss(i)-h, cbar, b, q, coop, r))/(2*h);
    stable(i) = abs(dphi) < 1;
    [~, a(i)] = nash_map(ss(i), cbar, b, q, coop, r);
end
end
