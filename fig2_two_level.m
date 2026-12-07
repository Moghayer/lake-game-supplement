%FIG2_TWO_LEVEL  Figure 2, Table 2 and the numbers of Section 3.
%   Two application levels, aL = 0.1 and aH = 0.8, lake with b = 0.6, q = 2,
%   initial stock s0 = 0.1, weights c = 0.3 and c = 0.8.
%   (a) class of the stage game in the (stock, c) plane with the paths,
%   (b) equilibrium map and cobweb for c = 0.8, (c) stock over 30 seasons.
%   The (Pn, Rn) plane of Appendix A is drawn by figA1_payoff_plane.m.

addpath('functions');
aL = 0.1; aH = 0.8; b = 0.6; q = 2; s0 = 0.1; n = 30;
cs = [0.3 0.8];
mk = {'o', 's'};
clsnames = {'deadlock', 'prisoners dilemma', 'chicken', 'harmony'};
clscol = [0.62 0.62 0.62; 0.84 0.38 0.30; 0.96 0.65 0.51; 0.57 0.77 0.87];

fprintf('\n=== Section 3 and Table 2 (aL = %.1f, aH = %.1f, b = %.1f, q = %d) ===\n', aL, aH, b, q);
for c = cs
    sp = switch_points(c, aL, aH);
    fprintf('c = %.1f: Rn + Pn = %.3f; deadlock->PD at g = %.2f; chicken at g = %.2f; harmony at g = %.2f\n', ...
            c, sp.line_sum, sp.g_pd, sp.g_chicken, sp.g_harmony);
end

sims = cell(1, 2);
for k = 1:2
    sims{k} = simulate_two_level(cs(k), aL, aH, s0, b, q, n);
    sm = sims{k};
    fprintf('\nc = %.1f: stock in seasons 1-10: %s\n', cs(k), sprintf('%.2f ', sm.s(2:11)));
    fprintf('        profiles seasons 1-24: %s\n', strjoin(sm.profile(1:24), ' '));
    fprintf('        stock after %d seasons: %.3f\n', n, sm.s(end));
end

% Steady state for c = 0.3 and payoffs (Section 3.2)
c = 0.3;
sH = fzero(@(s) s - 2*aH - lake_g(s, b, q), [3 6]);
gH = lake_g(sH, b, q);
fprintf('\nc = 0.3: steady state s = %.2f (g = %.2f)\n', sH, gH);
fprintf('  payoff with both high: %.2f; with both low for one season: %.2f\n', ...
        log(aH) - c*sH^2, log(aL) - c*(2*aL + gH)^2);

% Cycle for c = 0.8 (Section 3.3)
sL = fzero(@(s) s - 2*aL - lake_g(s, b, q), [1 2]);
gL = lake_g(sL, b, q);
st = stage_game(sL, 0.8, aL, aH, b, q);
fprintf('c = 0.8: permanent cooperation would give s = %.2f; game there: %s\n', sL, st.class);
chk = find(strcmp(sims{2}.profile, 'LH'));
fprintf('  chicken seasons: %s (period %d)\n', sprintf('%d ', chk), chk(2) - chk(1));
fprintf('  stock range on the cycle (seasons 6-30): %.2f to %.2f\n', ...
        min(sims{2}.s(7:end)), max(sims{2}.s(7:end)));

% Weight at which permanent cooperation becomes an equilibrium path (Section 6)
ccrit = log(aH/aL)/((aH - aL)*(aH + 3*aL + 2*gL));
fprintf('  permanent cooperation is an equilibrium path for c >= %.3f\n', ccrit);
sm = simulate_two_level(0.815, aL, aH, s0, b, q, 200);
fprintf('  check, c = 0.815: profiles in the last 20 seasons: %s\n', strjoin(unique(sm.profile(end-19:end)), ' '));
fprintf('  critical load 2*aL = %.1f vs upper fold of the lake 0.102\n', 2*aL);

% Figure 2
kfun = @(c) c*(aH - aL)/log(aH/aL);
% class index 1..4 (deadlock, PD, chicken, harmony) for stock grid S and weights C
classidx = @(S, C) 1 + (kfun(C).*(4*aH + 4*aL + 4*lake_g(S, b, q)) > 1) ...
    + (1 - kfun(C).*(3*aH + aL + 2*lake_g(S, b, q)) < 0) ...
    + (kfun(C).*(aH + 3*aL + 2*lake_g(S, b, q)) > 1);
figure('Position', [100 100 1000 740]);
% (a) class map in the (stock, c) plane
subplot(2, 2, 1); hold on
[S, C] = meshgrid(linspace(0, 5, 500), linspace(0.1, 1.2, 400));
image([0 5], [0.1 1.2], ind2rgb(classidx(S, C), clscol)); set(gca, 'YDir', 'normal');
for k = 1:2
    sm = sims{k};
    plot(sm.s(1:end-1), cs(k)*ones(1, n), mk{k}, 'MarkerFaceColor', 'w', 'MarkerEdgeColor', 'k');
    text(5.05, cs(k), sprintf('c = %.1f', cs(k)));
end
plot([sL sL], [0.1 1.2], 'k--'); plot([sH sH], [0.1 1.2], 'k:');
plot(sL, ccrit, 'kd', 'MarkerFaceColor', 'k');
text(sL + 0.05, ccrit + 0.05, sprintf('c = %.3f', ccrit));
text(0.15, 0.15, 'Deadlock'); text(2.35, 0.2, 'Prisoner''s dilemma');
text(2.6, 0.48, 'Chicken'); text(3.3, 0.95, 'Harmony');
xlim([0 5]); ylim([0.1 1.2]); xlabel('stock at the start of the season, s_{t-1}');
ylabel('weight on the lake, c'); title('(a) Stage game played');
% (b) equilibrium map and cobweb for c = 0.8
subplot(2, 2, 2); hold on
x = linspace(0, 3, 1500); gx = lake_g(x, b, q);
loads = [2*aH 2*aH aL+aH 2*aL];
for L = [2*aL aL+aH 2*aH], plot(x, L + gx, '-', 'Color', [0.8 0.8 0.8]); end
kx = classidx(x, 0.8);
for j = 1:4
    y = loads(j) + gx; y(kx ~= j) = NaN;
    plot(x, y, '-', 'Color', clscol(j,:), 'LineWidth', 2.5);
end
plot(x, x, 'k:');
sm = simulate_two_level(0.8, aL, aH, s0, b, q, 40);
cx = sm.s(1); cy = sm.s(1);
for t = 1:40, cx = [cx sm.s(t) sm.s(t+1)]; cy = [cy sm.s(t+1) sm.s(t+1)]; end
plot(cx, cy, 'k-', 'LineWidth', 0.5);
plot(sL, sL, 'ko', 'MarkerFaceColor', 'w');
xlim([0 2.6]); ylim([0 2.9]); xlabel('s_{t-1}'); ylabel('s_t');
title('(b) Equilibrium map, c = 0.8');
% (c) stock over time
subplot(2, 2, [3 4]); hold on
for k = 1:2
    sm = sims{k};
    plot(0:n, sm.s, '-', 'Color', [0.6 0.6 0.6]);
    for t = 1:n
        j = find(strcmp(clsnames, sm.class{t}));
        plot(t, sm.s(t+1), mk{k}, 'MarkerFaceColor', clscol(j,:), 'MarkerEdgeColor', 'k');
    end
    text(n + 0.5, sm.s(end), sprintf('c = %.1f', cs(k)));
end
xlim([0 32.5]); xlabel('season t'); ylabel('stock s_t');
title('(c) Stock over time (colour: class of the game played)');
print('-dpng', '-r200', fullfile('figures', 'fig2_two_level.png'));
