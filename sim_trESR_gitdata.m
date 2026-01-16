clear; close all; clc;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Simulation of the early time trESR spectrum of CuP.
%%%
%%% SUMMARY
%%%     - Download data from github,
%%%     - Simulate as a spin-polarized quartet state.
%%% ==================================================================
%%% Information about the installed EasySpin version
%%% ==================================================================
%%%  Version:          development
%%%  Expiration date:  none
%%%  mex files:        mexw64, all present
%%% ------------------------------------------------------------------
%%%  MATLAB version:   24.2.0.2712019 (R2024b)
%%%  Platform:         Microsoft Windows [Version 10.0.26100.7462]
%%% ------------------------------------------------------------------
%%%
%%% Gabriel Moise, Oxford, 2026
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
try easyspin; catch, error('EasySpin is required.'); end
% DOWNLOAD DATA
url = 'https://github.com/moisegabriel/trESRCuP/raw/refs/heads/main/trESREarlyTime.mat';
filename = 'trESREarlyTime.mat';
try
    websave(filename, url);
    load(filename);
    disp('File downloaded and loaded successfully.');
catch ME
    error('Failed to retrieve or load the file:\n%s', ME.message);
end

% OPTIONS
% Plotting?
plt = true;

% System parameters
Sys.S = 3/2;
Sys.g = [2.1117 2.1811 1.9770];
Sys.D =  [-3087 -2148 +5235];
Sys.HStrain = [820 492 3144];
Sys.initState = {[0.00 0.38 0.45 0.17],'uncoupled'};

% Experimental parameters
Exp.mwFreq = 9.7095;
Exp.Range = [min(B) max(B)];
Exp.nPoints = length(B);
Exp.Harmonic = 0;

% Run @pepper
[B_sim,S_sim] = pepper(Sys,Exp);
S_sim = S_sim./max(abs(S_sim));

% Plot
if plt
    figure(1)
    hold on; axis tight; grid minor;
    plot(B,S,'k','DisplayName','Exp.','LineWidth',1.5)
    plot(B_sim,S_sim,'r','DisplayName','Sim.','LineWidth',1.5)
    xlabel('Magnetic Field (mT)')
    ylabel('Norm. Intensity')
    legend show;
end
