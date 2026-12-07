%RUN_ALL  Reproduce all figures and numerical results of the paper.
%   Run from this folder in MATLAB (or GNU Octave). Figures are written to
%   ./figures and all printed numbers to results.txt.
close all; clc;
if ~exist('figures', 'dir'), mkdir('figures'); end
if exist('results.txt', 'file'), delete('results.txt'); end
diary('results.txt');
fprintf('Supplementary code: When the lake changes the game (Moghayer)\n');
fig1_lake_response
fig2_two_level
figA1_payoff_plane
fig3_continuous
fig_payoff_paths
robustness_checks
diary off
fprintf('\nDone. Figures in ./figures, numbers in results.txt\n');
