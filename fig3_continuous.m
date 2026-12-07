%FIG3_CONTINUOUS  Figure 3 and the numbers of Section 4 (continuous rate).
%   Non-cooperative and cooperative equilibrium maps, their fold curves in
%   the (b, cbar) plane with cbar = 1/c, the three regions at b = 0.6 for
%   q = 4, steady states and payoffs at cbar = 0.1, and the hysteresis in c.

addpath('functions');
b = 0.6;

fprintf('\n=== Section 4: continuous application rate ===\n');
for q = [2 4]
    fc = fold_curves(q, linspace(1e-3, 5, 400001));
    fprintf('q = %d: cusp at b = %.3f, cbar = %.3f\n', q, fc.cusp_b, fc.cusp_cbar);
end
q = 2;
[lo, hi] = region_bounds(b, q);
fprintf('q = 2, b = %.1f: region II exists: %d\n', b, ~isnan(lo));

q = 4;
[lo, hi] = region_bounds(b, q);
fprintf('q = 4, b = %.1f: region I cbar < %.3f; region II %.3f < cbar < %.3f; region III cbar > %.3f\n', ...
        b, lo, lo, hi, hi);
fprintf('  cooperative bistable band: %.3f < cbar < %.3f\n', 2*lo, 2*hi);
fprintf('  hysteresis in c: shift at c = %.1f, return only at c = %.1f\n', 1/hi, 1/lo);
fprintf('  ratio lo/hi = %.3f\n', lo/hi);

cbar = 0.1; c = 1/cbar;
[ss, stab, a] = steady_states(cbar, b, q);
fprintf('cbar = %.2f: steady states s = %s\n', cbar, sprintf('%.2f ', ss));
fprintf('  stable: %s\n', sprintf('%d ', stab));
fprintf('  application rate per farmer: %s\n', sprintf('%.3f ', a));
fprintf('  payoff per season: %s\n', sprintf('%.2f ', log(a) - c*ss.^2));

% Figure 3
figure('Position', [100 100 1000 420]);
subplot(1, 2, 1); hold on
fc = fold_curves(q, linspace(0.05, 3, 4000));
i = fc.icusp;
plot(fc.b(1:i), fc.cbar(1:i), 'b-', fc.b(i:end), fc.cbar(i:end), 'b-', 'LineWidth', 1.4);
plot(fc.b(1:i), 2*fc.cbar(1:i), 'm--', fc.b(i:end), 2*fc.cbar(i:end), 'm--', 'LineWidth', 1.4);
plot([b b], [0 0.6], 'k:');
text(b + 0.005, 0.02, 'I'); text(b + 0.005, 0.07, 'II'); text(b + 0.005, 0.25, 'III');
xlim([0.4 0.85]); ylim([0 0.6]);
xlabel('b (phosphorus loss rate)'); ylabel('cbar = 1/c (relative weight on farm income)');
title('(a) Regions, q = 4 (solid: Nash, dashed: cooperative)'); box off

subplot(1, 2, 2); hold on
x = linspace(0, 2.2, 800);
plot(x, x, 'k:');
cols = [0.17 0.63 0.17; 0.12 0.47 0.71; 0.84 0.15 0.16];
cbs = [0.03 0.10 0.25];
for k = 1:3
    plot(x, nash_map(x, cbs(k), b, q), '-', 'Color', cols(k,:), 'LineWidth', 1.4);
end
for k = 1:3
    [ss, stab] = steady_states(cbs(k), b, q, false, 2.2);
    for j = 1:numel(ss)
        if stab(j), fc_ = cols(k,:); else, fc_ = [1 1 1]; end
        plot(ss(j), ss(j), 'o', 'MarkerEdgeColor', cols(k,:), 'MarkerFaceColor', fc_, 'MarkerSize', 7);
    end
end
legend('diagonal', 'cbar = 0.03', 'cbar = 0.10', 'cbar = 0.25', 'Location', 'northwest');
xlim([0 2.2]); ylim([0 2.2]); xlabel('s(t-1)'); ylabel('s(t)');
title('(b) Non-cooperative map at b = 0.6'); box off
print('-dpng', '-r200', fullfile('figures', 'fig3_continuous.png'));
