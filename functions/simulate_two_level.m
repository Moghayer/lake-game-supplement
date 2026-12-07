function sim = simulate_two_level(c, aL, aH, s0, b, q, n, r)
%SIMULATE_TWO_LEVEL  Myopic Nash play in the two-level game (Section 3).
%   sim = SIMULATE_TWO_LEVEL(c, aL, aH, s0, b, q, n) plays n seasons from
%   the initial stock s0 and returns a struct with
%     s        stock at the end of seasons 0..n (s(1) = s0)
%     profile  cell array with the equilibrium profile of each season
%     class    cell array with the class of the stage game of each season
%     Rn, Pn   normalised payoffs of each season's stage game
%     U        n x 4 matrix of payoffs [R S T P] in each season
%     pay      payoff of a farmer on the equilibrium path (for LH: the
%              low-rate farmer in column 1, the high-rate farmer in column 2)
if nargin < 8, r = 1; end
s = zeros(1, n+1); s(1) = s0;
profile = cell(1, n); cls = cell(1, n);
Rn = zeros(1, n); Pn = zeros(1, n); U = zeros(n, 4); pay = nan(n, 2);
for t = 1:n
    st = stage_game(s(t), c, aL, aH, b, q, r);
    profile{t} = st.profile; cls{t} = st.class;
    Rn(t) = st.Rn; Pn(t) = st.Pn; U(t,:) = [st.R st.S st.T st.P];
    switch st.profile
        case 'LL', pay(t,:) = [st.R st.R];
        case 'HH', pay(t,:) = [st.P st.P];
        otherwise, pay(t,:) = [st.S st.T];
    end
    s(t+1) = st.load + st.g;
end
sim = struct('s',s,'profile',{profile},'class',{cls},'Rn',Rn,'Pn',Pn, ...
             'U',U,'pay',pay);
end
