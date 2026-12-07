function [lo, hi] = region_bounds(b, q, r)
%REGION_BOUNDS  Values of cbar that bound region II for a given b.
%   [lo, hi] = REGION_BOUNDS(b, q) returns the lower and upper value of
%   cbar between which the non-cooperative map has two stable steady states
%   (region II). Below lo: region I; above hi: region III. Returns NaN if b
%   lies beyond the cusp (no region II). For the cooperative map the bounds
%   are 2*lo and 2*hi (Result 3).
if nargin < 3, r = 1; end
fc = fold_curves(q, linspace(1e-4, 6, 200001), r);
d  = fc.b - b;
idx = find(d(1:end-1).*d(2:end) < 0);
if numel(idx) < 2, lo = NaN; hi = NaN; return; end
vals = zeros(1, 2);
for k = 1:2
    i = idx(k);
    w = d(i)/(d(i) - d(i+1));               % linear interpolation in s
    vals(k) = fc.cbar(i) + w*(fc.cbar(i+1) - fc.cbar(i));
end
lo = max(min(vals), 0);                      % a negative fold means no lower bound
hi = max(vals);
end
