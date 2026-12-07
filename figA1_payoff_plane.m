%FIGA1_PAYOFF_PLANE  Figure A.1: classes of symmetric 2x2 games in the
%   normalised (Pn, Rn) plane and the stage games visited along the
%   equilibrium paths for c = 0.3 and c = 0.8 (Result 1, Appendix A).

addpath('functions');
aL = 0.1; aH = 0.8; b = 0.6; q = 2; s0 = 0.1; n = 40;
cs = [0.3 0.8]; mk = {'o', 's'};
% colours: deadlock, PD, chicken, harmony, stag hunt
col = [0.62 0.62 0.62; 0.84 0.38 0.30; 0.96 0.65 0.51; 0.57 0.77 0.87; 0.90 0.90 0.78];
col = 1 - 0.55*(1 - col);                       % lighter background
[P, R] = meshgrid(linspace(-0.8, 1.05, 400), linspace(0, 1.5, 400));
reg = ones(size(P));                            % deadlock
reg(P >= 0 & P < R & R <= 1) = 2;               % prisoner's dilemma
reg(P < 0 & R <= 1) = 3;                        % chicken
reg(P < 0 & R > 1) = 4;                         % harmony
reg(P >= 0 & R > 1) = 5;                        % stag hunt
figure('Position', [100 100 620 460]); hold on
image([-0.8 1.05], [0 1.5], ind2rgb(reg, col)); set(gca, 'YDir', 'normal');
for k = 1:2
    sp = switch_points(cs(k), aL, aH);
    Pl = linspace(-0.8, 1.05, 50);
    plot(Pl, sp.line_sum - Pl, 'k-');
    sm = simulate_two_level(cs(k), aL, aH, s0, b, q, n);
    plot(sm.Pn, sm.Rn, mk{k}, 'MarkerFaceColor', 'w', 'MarkerEdgeColor', 'k');
    text(-0.10, sp.line_sum + 0.12, sprintf('c = %.1f', cs(k)));
end
text(-0.35, 1.38, 'Harmony'); text(0.3, 1.35, 'Stag hunt'); text(-0.7, 0.3, 'Chicken');
text(0.12, 0.75, 'PD'); text(0.6, 0.22, 'Deadlock');
xlim([-0.8 1.05]); ylim([0 1.5]);
xlabel('normalised payoff of mutual high use, P'); ylabel('normalised payoff of mutual cooperation, R');
print('-dpng', '-r200', fullfile('figures', 'figA1_payoff_plane.png'));
