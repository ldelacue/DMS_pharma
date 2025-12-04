%% Psychommetric_pharma_DMS
% Plots mean psychommetric curves in baseline, BiasR1 and BiasR2 blocks
% across subjects in Pharma and Saline sessions. Needs msep

%                                                Luis de la Cuesta 12/2025
clear all
close all

AllMusc_A = [];
AllMusc_B = [];
AllSal_A  = [];
AllSal_B  = [];


%% load dataset (individual subject, exp. manipulation and opto ephoc)
Manipulation = 'Bilateral';
ResBiasType  = 1; % 0 for pR2 and 1 for c
Punishment   = 0;
Histology    = 'Both';
load('RP_Pharma_Struct.mat')
Condition    = RP_Pharma_Struct;


BlockChanges         = [120, 270, 420, 540];                  % (global variables: these variables do not change)
BlockLengths         = [120, 150, 150, 120  ];
ProgrammedFirstTrialInBlock    = [1,  121,  271, 421];                  % Blocks are session divisions in which  an experimental variable is manipulated (in this case we manipulate RP1 and RP2 blockwise)
%  ProgrammedFirstTrialInSubBlock = [1,61,121, 181, 241, 301, 361, 421, 481]; % SubBlocks are datachunks of 60 trials. Normally, there are 3 subblocks per block. Each subblock will constitute a data point.
ProgrammedFirstTrialInSubBlock = [1,31,61,91,121,151,181,211,241,271,301,331,361,391,421,451,481,511]; % SubBlocks are datachunks of 60 trials. Normally, there are 3 subblocks per block. Each subblock will constitute a data point.

%Select subjects to loop over
cond1 = strcmp({Condition.BiasOrder}, 'A');
cond2 = strcmp({Condition.Material}, 'Muscimol');
cond3 = strcmp({Condition.Histology}, Histology);
cond4 = strcmp({Condition.Infusion}, Manipulation);
idx = cond1 & cond2 & cond3 & cond4;
SubjectRow = Condition(idx);

for iSubj = 1:length(SubjectRow)
    animalID = SubjectRow(iSubj).animalID;

    %Muscimol A
    cond1 = strcmp({Condition.BiasOrder}, 'A');
    cond2 = strcmp({Condition.Material}, 'Muscimol');
    cond3 = strcmp({Condition.animalID}, animalID);
    cond4 = strcmp({Condition.Infusion}, Manipulation);
    idx = cond1 & cond2 & cond3 & cond4;
    matchingRow = Condition(idx);

    Muscimol_A_allBData = matchingRow.allBData;
    Muscimol_A_allBDataKDB = matchingRow.allBDataKDB;
    Muscimol_A_allBDataKDB(:,15) = 1;

    %Muscimol B
    cond1 = strcmp({Condition.BiasOrder}, 'B');
    cond2 = strcmp({Condition.Material}, 'Muscimol');
    cond3 = strcmp({Condition.animalID}, animalID);
    cond4 = strcmp({Condition.Infusion}, Manipulation);
    idx = cond1 & cond2 & cond3 & cond4;
    matchingRow = Condition(idx);

    Muscimol_B_allBData = matchingRow.allBData;
    Muscimol_B_allBDataKDB = matchingRow.allBData;
    Muscimol_B_allBDataKDB(:,15) = 1;

    %Saline A
    cond1 = strcmp({Condition.BiasOrder}, 'A');
    cond2 = strcmp({Condition.Material}, 'Saline');
    cond3 = strcmp({Condition.animalID}, animalID);
    cond4 = strcmp({Condition.Infusion}, Manipulation);
    idx = cond1 & cond2 & cond3 & cond4;
    matchingRow = Condition(idx);

    Saline_A_allBData = matchingRow.allBData;
    Saline_A_allBDataKDB = matchingRow.allBDataKDB;

    %Saline B
    cond1 = strcmp({Condition.BiasOrder}, 'B');
    cond2 = strcmp({Condition.Material}, 'Saline');
    cond3 = strcmp({Condition.animalID}, animalID);
    cond4 = strcmp({Condition.Infusion}, Manipulation);
    idx   = cond1 & cond2 & cond3 & cond4;
    matchingRow = Condition(idx);

    Saline_B_allBData    = matchingRow.allBData;
    Saline_B_allBDataKDB = matchingRow.allBDataKDB;

    Experiments   = {'Saline A', 'Saline B', 'Muscimol A', 'Muscimol B'};
    %% Now lets compute some stimulus-wise Pr2 for each block of interest (baseline, biasR1, biasR2, n = last 90 trials of block)
    for iExp = 1:length(Experiments)
        switch Experiments{iExp}
            case 'Saline A'
                Data_allBData = Saline_A_allBData;
                BiasOrder     = {'A'};
                [pR2_baseline_SalineA(iSubj,:),pR2_biasR1_SalineA(iSubj,:),pR2_biasR2_SalineA(iSubj,:)] = Compute_PsychommetricCurves_Contingencies(Data_allBData,BiasOrder)    ;
            case 'Saline B'
                Data_allBData = Saline_B_allBData;
                BiasOrder     = {'B'};
                [pR2_baseline_SalineB(iSubj,:),pR2_biasR1_SalineB(iSubj,:),pR2_biasR2_SalineB(iSubj,:)] = Compute_PsychommetricCurves_Contingencies(Data_allBData,BiasOrder)     ;
            case 'Muscimol A'
                Data_allBData = Muscimol_A_allBData;
                BiasOrder     = {'A'};
                [pR2_baseline_MuscimolA(iSubj,:),pR2_biasR1_MuscimolA(iSubj,:),pR2_biasR2_MuscimolA(iSubj,:)] = Compute_PsychommetricCurves_Contingencies(Data_allBData,BiasOrder)    ;
            case 'Muscimol B'
                Data_allBData = Muscimol_B_allBData;
                BiasOrder     = {'B'};
                [pR2_baseline_MuscimolB(iSubj,:),pR2_biasR1_MuscimolB(iSubj,:),pR2_biasR2_MuscimolB(iSubj,:)] = Compute_PsychommetricCurves_Contingencies(Data_allBData,BiasOrder)     ;
        end
    end

end
%% Plotting
orange = [0 0.4470 0.7410];
blue   = [0.8500 0.3250 0.0980];
xxaxis = [1:1:6]; % At this point just plot stimuli 1 to 6. Real values are in the RP_Pharma_Struct.StimSequence_Hz

%Concatenate Order A and B, the only thing that matters is the contingency in the block (baseline, biasR1 or biasR2)

pR2_baseline_Saline_all = [pR2_baseline_SalineA; pR2_baseline_SalineB];
pR2_biasR1_Saline_all   = [pR2_biasR1_SalineA; pR2_biasR1_SalineB];
pR2_biasR2_Saline_all   = [pR2_biasR2_SalineA; pR2_biasR2_SalineB];

pR2_baseline_Muscimol_all = [pR2_baseline_MuscimolA; pR2_baseline_MuscimolB];
pR2_biasR1_Muscimol_all   = [pR2_biasR1_MuscimolA; pR2_biasR1_MuscimolB];
pR2_biasR2_Muscimol_all   = [pR2_biasR2_MuscimolA; pR2_biasR2_MuscimolB];

mean_pR2_baseline_Muscimol = mean(pR2_baseline_Muscimol_all,1);
mean_pR2_biasR1_Muscimol   = mean(pR2_biasR1_Muscimol_all,1);
mean_pR2_biasR2_Muscimol   = mean(pR2_biasR2_Muscimol_all,1);

sem_pR2_baseline_Muscimol = std(pR2_baseline_Muscimol_all,1)./sqrt(size(pR2_baseline_Muscimol_all,1));
sem_pR2_biasR1_Muscimol   = std(pR2_biasR1_Muscimol_all,1)./sqrt(size(pR2_biasR1_Muscimol_all,1));
sem_pR2_biasR2_Muscimol   = std(pR2_biasR2_Muscimol_all,1)./sqrt(size(pR2_biasR2_Muscimol_all,1));

mean_pR2_baseline_Saline = mean(pR2_baseline_Saline_all,1);
mean_pR2_biasR1_Saline   = mean(pR2_biasR1_Saline_all,1);
mean_pR2_biasR2_Saline   = mean(pR2_biasR2_Saline_all,1);

sem_pR2_baseline_Saline = std(pR2_baseline_Saline_all,1)./sqrt(size(pR2_baseline_Saline_all,1));
sem_pR2_biasR1_Saline   = std(pR2_biasR1_Saline_all,1)./sqrt(size(pR2_biasR1_Saline_all,1));
sem_pR2_biasR2_Saline   = std(pR2_biasR2_Saline_all,1)./sqrt(size(pR2_biasR2_Saline_all,1));

figure;
ax = arrayfun( @(i) subplot(1,2,i,'NextPlot','add','Box','on'), [1:2] );
arrayfun( @(i) errorbar( ax(1), xxaxis, mean_pR2_baseline_Saline,sem_pR2_baseline_Saline,'color', orange ), [1] )     % Plot individual sessions
arrayfun( @(i) errorbar( ax(1), xxaxis, mean_pR2_biasR1_Saline,sem_pR2_biasR1_Saline,'color', orange ), [1] )     % Plot individual sessions
p1 = arrayfun( @(i) errorbar( ax(1), xxaxis, mean_pR2_biasR2_Saline,sem_pR2_biasR2_Saline,'color', orange ), [1] )    ; % Plot individual sessions
p2 = arrayfun( @(i) errorbar( ax(1), xxaxis, mean_pR2_baseline_Muscimol,sem_pR2_baseline_Muscimol,'color', blue ), [1] ) ;    % Plot individual sessions
arrayfun( @(i) errorbar( ax(1), xxaxis, mean_pR2_biasR1_Muscimol,sem_pR2_biasR1_Muscimol,'color', blue ), [1] )     % Plot individual sessions
arrayfun( @(i) errorbar( ax(1), xxaxis, mean_pR2_biasR2_Muscimol,sem_pR2_biasR2_Muscimol,'color', blue ), [1] )    ; % Plot individual sessions
arrayfun( @(i) axis( ax(1), [xxaxis(1)-0.5 xxaxis(end)+0.5 0.0 1.0]), [2]);
title (ax(1), 'Psychommetric performance in baseline/R1-better/R2-better')
ylabel(ax(1),'PR2')
xlabel(ax(1),'Stimulus Nr.')

arrayfun( @(i) plot( ax(2), xxaxis, mean(pR2_biasR2_Saline_all,1)-mean(pR2_baseline_Saline_all,1),'color', orange ), [1] )
arrayfun( @(i) plot( ax(2), xxaxis, mean(pR2_biasR1_Saline_all,1)-mean(pR2_baseline_Saline_all,1),'color', orange ), [1] )
arrayfun( @(i) plot( ax(2), xxaxis, mean(pR2_biasR2_Muscimol_all,1)-mean(pR2_baseline_Muscimol_all,1),'color', blue ), [1] )
arrayfun( @(i) plot( ax(2), xxaxis, mean(pR2_biasR1_Muscimol_all,1)-mean(pR2_baseline_Muscimol_all,1),'color', blue ), [1] )

legend([p1 p2], {'Saline','Muscimol'})
title (ax(2), ' ΔPR2 in BiasR1 and BiasR2 rel to baseline')
xlabel(ax(2),'Stimulus Nr.')

%% Stats

%% Helper functions

%% function[AllPR2_Sess,Allcriterions_Sess,Alldprimes_Sess]=compute_blockwise_metrics(Data_allBData,Data_allBDataKDB)

function [AllPR2_Sess,Allcriterions_Sess,Alldprimes_Sess]=compute_blockwise_metrics(Data_allBData,Data_allBDataKDB)
Aborted = isnan(Data_allBData(:,9));
Datamatrix = Data_allBData;
UpallBDataKDB = Data_allBDataKDB(~Aborted,:);
Alldprimes_Sess       = zeros(max(Datamatrix(:,16)),18);
Allcriterions_Sess    = zeros(max(Datamatrix(:,16)),18);
AllPR2_Sess           = zeros(max(Datamatrix(:,16)),18);
AllResponseTimeR1     = zeros(max(Datamatrix(:,16)),18);
AllwithdrawalRates    = zeros(max(Datamatrix(:,16)),18);

for iSess = 1:max(Datamatrix(:,16)) % for all sessions

    ThisSessionTrials = find(Datamatrix(:,16)==iSess);
    N = size(ThisSessionTrials,1);  % number of rows in your data
    idx = ceil((1:N)'/30);          % create the grouping column (as a column vector)
    data_with_idx = [ThisSessionTrials idx];     % append it as the last column
    Datamatrix(ThisSessionTrials,17)=idx;
    ThisSessionData   = Datamatrix(ThisSessionTrials,:);
    LastTrial      = length(ThisSessionData);
    SessionData   = Datamatrix(Datamatrix(:,16)==iSess,:);
    PR2(iSess)  =  length(find(UpallBDataKDB(:,3)==2 & UpallBDataKDB(:,6)==iSess)) / length(find( UpallBDataKDB(:,6)==iSess));
    RewR2(iSess) = length(find(UpallBDataKDB(:,3)==2 & UpallBDataKDB(:,4)==1 & UpallBDataKDB(:,6)==iSess));
    RewR1(iSess) = length(find(UpallBDataKDB(:,3)==1 & UpallBDataKDB(:,4)==1 & UpallBDataKDB(:,6)==iSess));

    RelR2Rate = RewR2 ./ (RewR1+RewR2);

    for jSubBlock = 1:max(Datamatrix(ThisSessionTrials,17)) % for all blocks in this session

        Data   = Datamatrix(Datamatrix(:,17) == jSubBlock & Datamatrix(:,16)==iSess,:);
        Rewards                =     length(Data(Data(:,9)==1));
        Withdrawals            =     length (find (isnan (Data (:,5))==1));
        CleanData              =     Data(not(isnan(Data(:,5))),:); %Clean NaN trials
        R1trials               =     CleanData(:,5)==1;
        R2trials               =     CleanData(:,5)==2;
        RewardRate             =     Rewards/length(CleanData);
        Format                 =     1;
        ExtremeStimdprime      =     0;
        Categorywisedprime     =     0;
        [dprime,criterion,PR2] = compute_SDT_metrics(Data, Format,ExtremeStimdprime,Categorywisedprime );
        Alldprimes_Sess(iSess,jSubBlock)        = dprime;
        Allcriterions_Sess(iSess,jSubBlock)     = criterion;
        AllPR2_Sess (iSess,jSubBlock)           = PR2;
    end

end
end

%%  function pR2_Psych_cont = Compute_PsychommetricCurves_Contingencies(Data_allBData)
% Now lets compute some stimulus-wise Pr2 for each block of interest (baseline, biasR1, bias R2, n = 90 trials, 3 blocks * 30 trials)

function [pR2_baseline,pR2_bias_R1,pR2_bias_R2] = Compute_PsychommetricCurves_Contingencies(Data_allBData,BiasOrder)
contingencies = {'Baseline','R1 better','R2 better'} ;
Aborted       = isnan(Data_allBData(:,5));
Datamatrix    = Data_allBData;

for iSess = 1:max(Datamatrix(:,16)) % for all sessions
    ThisSessionTrials = find(Datamatrix(:,16)==iSess);
    N = size(ThisSessionTrials,1);  % number of rows in your data
    idx = ceil((1:N)'/30);          % create the grouping column (as a column vector)
    Datamatrix(ThisSessionTrials,17)=idx;
end

UpDatamatrix = Datamatrix(~Aborted,:);

for iCont = 1:length(contingencies)
    switch contingencies{iCont}
        case 'Baseline'
            SubBlockOfInterest         = [2,3,4];
            
            TrialsOfInterest = find(UpDatamatrix(:,17)==SubBlockOfInterest(1)|UpDatamatrix(:,17)==SubBlockOfInterest(2)|...
                UpDatamatrix(:,17)==SubBlockOfInterest(3));
            [Leftw_baseline,Outcome_baseline] = PrepPsychommetricTable (  UpDatamatrix, TrialsOfInterest);
            pR2_baseline = Leftw_baseline(4,:);

        case 'R1 better'
            if strcmp (BiasOrder,'A')
                SubBlockOfInterest        = [7,8,9];
            elseif strcmp(BiasOrder,'B')
                SubBlockOfInterest        = [12,13,14];
            end

            TrialsOfInterest = find(UpDatamatrix(:,17)==SubBlockOfInterest(1)|UpDatamatrix(:,17)==SubBlockOfInterest(2)|...
                UpDatamatrix(:,17)==SubBlockOfInterest(3));
            [Leftw_bias_R1,Outcome_bias_R1] = PrepPsychommetricTable (  UpDatamatrix, TrialsOfInterest);
            pR2_bias_R1 = Leftw_bias_R1(4,:);

        case 'R2 better'
            if strcmp (BiasOrder,'A')
                SubBlockOfInterest        = [12,13,14];
            elseif strcmp(BiasOrder,'B')
                SubBlockOfInterest        = [7,8,9];
            end

            TrialsOfInterest = find(UpDatamatrix(:,17)==SubBlockOfInterest(1)|UpDatamatrix(:,17)==SubBlockOfInterest(2)...
                |UpDatamatrix(:,17)==SubBlockOfInterest(3));
            [Leftw_bias_R2,Outcome_bias_R2] = PrepPsychommetricTable (  UpDatamatrix, TrialsOfInterest);
            pR2_bias_R2 = Leftw_bias_R2(4,:);
    end

end

end
%% function [Leftw,Outcome] = PrepPsychommetricTable ( UpallBData, TrialsOfInterest)

function [Leftw,Outcome] = PrepPsychommetricTable ( UpallBData, TrialsOfInterest)

for iStim=1:max(UpallBData(:,3)) % Loop over stim

    Leftw(1,iStim)        = length(find(UpallBData(TrialsOfInterest,3)==iStim & UpallBData(TrialsOfInterest,5)==2));     %find nr of RII (leftwards) responses for each stim
    Leftw(2,iStim)        = length(find(UpallBData(TrialsOfInterest,3)==iStim & UpallBData(TrialsOfInterest,5)==1));     %find nr of RI (rightwards) responses for each stim

    Outcome(1,iStim)      = length(find(UpallBData(TrialsOfInterest,3)==iStim & UpallBData(TrialsOfInterest,6)==1));     %find nr of hits for each stim
    Outcome(2,iStim)      = length(find(UpallBData(TrialsOfInterest,3)==iStim & UpallBData(TrialsOfInterest,6)==0));     %find nr of FA for each stim

    % Correction for cases with exclusive response. Create half a response
    % for the unchosen response. This avoids infinity values in perceptual
    % space calculations.

    if     Leftw(1,iStim) == 0
        Leftw(1,iStim) = 0.5;
    elseif Leftw(2,iStim) == 0
        Leftw(2,iStim) = 0.5;
    end

end

Leftw(3,:)=sum(Leftw,1);
Leftw(4,:)=Leftw(1,:)./Leftw(3,:);
Leftw(5,:)=msep(Leftw(4,:),Leftw(3,:));
end
