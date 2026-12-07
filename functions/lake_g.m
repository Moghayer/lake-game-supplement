function g = lake_g(s, b, q, r)
%LAKE_G  Phosphorus left in the lake after natural loss and recycling.
%   g = LAKE_G(s, b, q) returns g(s) = (1-b)*s + s^q/(1+s^q), equation (1)
%   of the paper. The optional argument r scales the recycling term
%   (r = 1 in the paper and is the default).
if nargin < 4, r = 1; end
g = (1 - b).*s + r.*s.^q./(1 + s.^q);
end
