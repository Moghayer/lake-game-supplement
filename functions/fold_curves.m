function fc = fold_curves(q, s, r)
%FOLD_CURVES  Fold curves of the equilibrium map in the (b, cbar) plane.
%   fc = FOLD_CURVES(q, s) evaluates the parametric fold curves of
%   equation (9) on the grid s:
%     b(s)    = r*s^(q-1)*(q + 1 + s^q) / (2*(1 + s^q)^2)
%     cbar(s) = h(s) = b(s)*s^2 - r*s^(q+1)/(1 + s^q)
%   and returns them together with the cusp (the maximum of b along the
%   curve). Between the two branches the non-cooperative map has three
%   steady states; for the cooperative map multiply cbar by 2 (Result 3).
if nargin < 3, r = 1; end
bf = r.*s.^(q-1).*(q + 1 + s.^q)./(2*(1 + s.^q).^2);
cf = bf.*s.^2 - r.*s.^(q+1)./(1 + s.^q);
[~, i] = max(bf);
fc = struct('s',s,'b',bf,'cbar',cf,'cusp_b',bf(i),'cusp_cbar',cf(i), ...
            'cusp_s',s(i),'icusp',i);
end
