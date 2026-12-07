%ROBUSTNESS_CHECKS  Numbers of Section 3.4 and of Result 4 (Section 4.3).
%   (1) Two application levels with aL = 0.04: cooperation can keep the lake clear.
%   (2) n farmers: bistable band of the non-cooperative and cooperative maps.

addpath('functions');
b = 0.6;

% ---------- (1) Section 3.4 ----------
q = 2; aL = 0.04; aH = 0.8; s0 = 0.1;
sL = fzero(@(s) s - 2*aL - lake_g(s, b, q), [0 0.4]);
fprintf('\n=== Section 3.4: aL = %.2f, aH = %.1f, b = %.1f, q = %d ===\n', aL, aH, b, q);
fprintf('cooperation steady state s = %.2f (clear branch)\n', sL);
ccl = log(aH/aL)/((aH - aL)*(aH + 3*aL + 2*lake_g(sL, b, q)));
fprintf('permanent cooperation is an equilibrium path for c >= %.2f\n', ccl);
longrun = @(c) strjoin(unique(getfield(simulate_two_level(c, aL, aH, s0, b, q, 1500), 'class')(1101:1500)), ' + ');
prev = longrun(0.01); cprev = 0.01;
fprintf('  from c = 0.01: long-run games %s\n', prev);
for c = 0.02:0.01:3.50
    lab = longrun(c);
    if ~strcmp(lab, prev)
        lo = cprev; hi = c;               % refine the switch by bisection
        for k = 1:20
            m = (lo + hi)/2;
            if strcmp(longrun(m), prev), lo = m; else, hi = m; end
        end
        fprintf('  from c = %.3f: long-run games %s\n', hi, lab);
        prev = lab;
    end
    cprev = c;
end
sm = simulate_two_level(3.0, aL, aH, s0, b, q, 3000);
idx = find(strcmp(sm.profile, 'LH'));
st = sm.s(end-999:end);
fprintf('c = 3.0: seasons between defections %s; stock between %.2f and %.2f;\n', ...
        sprintf('%d ', diff(idx(end-5:end))), min(st), max(st));
fprintf('        share of seasons with s < 0.41: %.2f\n', mean(st < 0.41));

% ---------- (2) Result 4 ----------
q = 4;
[lo, hi] = region_bounds(b, q);   % non-cooperative bounds for n = 2
fprintf('\n=== Result 4: n farmers, b = %.1f, q = %d ===\n', b, q);
for n = [2 5 10]
    fprintf('n = %2d: non-cooperative band %.4f < cbar < %.4f; cooperative band %.3f < cbar < %.3f\n', ...
            n, 2*lo/n, 2*hi/n, 2*lo, 2*hi);
end
