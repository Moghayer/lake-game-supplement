function sp = switch_points(c, aL, aH)
%SWITCH_POINTS  Values of g(s) at which the stage game changes class.
%   sp = SWITCH_POINTS(c, aL, aH) returns a struct with
%     k          c*(aH-aL)/log(aH/aL), equation (7)
%     line_sum   Rn + Pn = 1 - 2k(aH-aL), constant in s (Result 1)
%     g_pd       deadlock -> prisoner's dilemma (Rn = Pn)
%     g_chicken  Pn < 0 from here on, equation (8)
%     g_harmony  Rn > 1 from here on, equation (8)
k = c*(aH - aL)/log(aH/aL);
sp.k = k;
sp.line_sum  = 1 - 2*k*(aH - aL);
sp.g_pd      = (1/k - 4*aH - 4*aL)/4;
sp.g_chicken = (1/k - 3*aH - aL)/2;
sp.g_harmony = (1/k - aH - 3*aL)/2;
end
