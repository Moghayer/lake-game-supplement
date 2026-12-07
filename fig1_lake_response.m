%FIG1_LAKE_RESPONSE  Figure 1 and the numbers of Section 2.1.
%   Steady states of the lake under a constant total load a = a1 + a2:
%   a = b*s - s^q/(1+s^q). Stable branches solid, unstable branch dashed,
%   folds marked, hysteresis band shaded. Also prints the fold loads and
%   the thresholds for hysteresis and irreversibility.
%   Based on the original script lake.m.

addpath('functions');
b = 0.6;
qs = [2 4];
xmax = [0.16 0.35];

fprintf('\n=== Section 2.1: steady states of the lake (b = %.2f) ===\n', b);
figure('Position', [100 100 1000 420]);
for k = 1:2
    q = qs(k);
    s = linspace(0, 2.6, 4000);
    a = b*s - s.^q./(1 + s.^q);
    da = diff(a);
    iflip = find(da(1:end-1).*da(2:end) < 0) + 1;     % the two folds
    i1 = iflip(1); i2 = iflip(2);
    fprintf('q = %d: upper fold a = %.3f at s = %.2f; lower fold a = %.3f at s = %.2f\n', ...
            q, a(i1), s(i1), a(i2), s(i2));

    subplot(1, 2, k); hold on
    patch([a(i2) a(i1) a(i1) a(i2)], [0 0 2.6 2.6], [0.96 0.84 0.55], ...
          'EdgeColor', 'none', 'FaceAlpha', 0.45);
    plot(a(1:i1), s(1:i1), 'b-', 'LineWidth', 2);
    plot(a(i1:i2), s(i1:i2), '--', 'Color', [0.45 0.45 0.45], 'LineWidth', 1.2);
    plot(a(i2:end), s(i2:end), 'b-', 'LineWidth', 2);
    plot([a(i1) a(i2)], [s(i1) s(i2)], 'k.', 'MarkerSize', 18);
    % jump to the high branch at the upper fold (red), return at the lower fold (green)
    jh = i2 - 1 + find(a(i2:end) >= a(i1), 1);
    jl = find(a(1:i1) >= a(i2), 1);
    red = [0.69 0.23 0.18]; green = [0.18 0.49 0.20];
    plot([a(i1) a(i1)], [s(i1) s(jh)], '-', 'Color', red, 'LineWidth', 1.3);
    plot(a(i1), s(jh) - 0.03, '^', 'Color', red, 'MarkerFaceColor', red, 'MarkerSize', 6);
    plot([a(i2) a(i2)], [s(i2) s(jl)], '-', 'Color', green, 'LineWidth', 1.3);
    plot(a(i2), s(jl) + 0.03, 'v', 'Color', green, 'MarkerFaceColor', green, 'MarkerSize', 6);
    xlabel('constant total phosphorus load a'); ylabel('steady-state stock s');
    title(sprintf('(%s) b = %.1f, q = %d', char('a' + k - 1), b, q));
    if q == 2, ylim([0 1.6]); else, ylim([0 2.6]); end
    xlim([0 xmax(k)]); box off
end
print('-dpng', '-r200', fullfile('figures', 'fig1_lake_response.png'));

% Thresholds for hysteresis and irreversibility (Section 2.1)
sg = linspace(1e-4, 5, 2000001);
for q = qs
    bh = max(q*sg.^(q-1)./(1 + sg.^q).^2);
    bi = (q - 1)^((q - 1)/q)/q;
    fprintf('q = %d: hysteresis if b < %.3f; irreversible if b < %.3f\n', q, bh, bi);
end
fprintf('(for q = 2: 3*sqrt(3)/8 = %.4f)\n', 3*sqrt(3)/8);
