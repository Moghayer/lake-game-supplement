%FIG_PAYOFF_PATHS  Payoffs R, S, T, P along the equilibrium path, with the
%   equilibrium payoffs marked in red, for c = 0.3 and c = 0.8. This is the
%   figure of the original script dyn_nash1.m (plt = 1); it is not in the
%   paper but helps to read Figure 2.

addpath('functions');
aL = 0.1; aH = 0.8; b = 0.6; q = 2; s0 = 0.1; n = 30;
cs = [0.3 0.8];
figure('Position', [100 100 1000 420]);
for k = 1:2
    sm = simulate_two_level(cs(k), aL, aH, s0, b, q, n);
    t = 1:n;
    subplot(1, 2, k); hold on
    plot(t, sm.U(:,1), 'g-p', t, sm.U(:,2), 'c-o', t, sm.U(:,3), 'b-s', t, sm.U(:,4), 'k-^');
    plot(t, sm.pay(:,1), 'r.', 'MarkerSize', 18);
    plot(t, sm.pay(:,2), 'r.', 'MarkerSize', 18);
    legend('R: low-low', 'S: low-high', 'T: high-low', 'P: high-high', 'equilibrium', ...
           'Location', 'southwest');
    xlabel('season t'); ylabel('payoff \pi'); title(sprintf('c = %.1f', cs(k))); box off
end
print('-dpng', '-r200', fullfile('figures', 'fig_payoff_paths.png'));
