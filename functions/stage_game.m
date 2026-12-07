function out = stage_game(s_prev, c, aL, aH, b, q, r, sw)
%STAGE_GAME  The two-level stage game G(s) of Section 3 and its Nash play.
%   out = STAGE_GAME(s_prev, c, aL, aH, b, q) builds the stage game for the
%   inherited stock s_prev and returns a struct with
%     R, S, T, P   payoffs of (low,low), (low,high), (high,low), (high,high),
%                  first entry = own action (Appendix A)
%     Rn, Pn       normalised payoffs (S = 0, T = 1), equation (7)
%     class        'harmony', 'prisoners dilemma', 'deadlock', 'chicken' or
%                  'stag hunt'
%     profile      equilibrium profile played: 'LL', 'HH' or 'LH'
%     load         total load a1 + a2 of that profile
%   r (default 1) scales recycling. sw selects the equilibrium if both
%   symmetric profiles are Nash (stag hunt): 1 = payoff dominant (default),
%   2 = conservative (low). Result 1 shows that this case never occurs.
%   The selection logic follows the original script dyn_nash1.m.
if nargin < 7, r = 1; end
if nargin < 8, sw = 1; end
g = lake_g(s_prev, b, q, r);
R = log(aL) - c*(2*aL + g)^2;
S = log(aL) - c*(aL + aH + g)^2;
T = log(aH) - c*(aH + aL + g)^2;
P = log(aH) - c*(2*aH + g)^2;
Rn = (R - S)/(T - S);
Pn = (P - S)/(T - S);
if R >= T && P >= S                 % both symmetric profiles are Nash
    cls = 'stag hunt';
    if sw == 1 && P > R, prof = 'HH'; else, prof = 'LL'; end
elseif R >= T && P < S               % low is dominant
    cls = 'harmony'; prof = 'LL';
elseif P >= S && R < T               % high is dominant
    if Rn > Pn, cls = 'prisoners dilemma'; else, cls = 'deadlock'; end
    prof = 'HH';
else                                 % S > P and T > R: asymmetric equilibria
    cls = 'chicken'; prof = 'LH';
end
switch prof
    case 'LL', load = 2*aL;
    case 'HH', load = 2*aH;
    otherwise, load = aL + aH;
end
out = struct('R',R,'S',S,'T',T,'P',P,'Rn',Rn,'Pn',Pn, ...
             'class',cls,'profile',prof,'load',load,'g',g);
end
