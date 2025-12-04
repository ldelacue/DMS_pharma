%% GLM_pharma_DMS
% Stand-alone script. Fits GLM model to study the effects of past trial outcomes in present choices.
% Fits spearate models to Saline vs Muscimol session. Helper functions are at the end of the script

clear all
close all

Exp_Man      = 'RP';
Histology    = 'Both';
Manipulation = 'Bilateral';
Materials    = {'Muscimol','Saline'};
TrialsInPast = [1,2,3,4]; %Trial history

if strcmp(Exp_Man, 'RP')
    load('RP_Pharma_Struct.mat')
    Condition    = RP_Pharma_Struct;
elseif strcmp(Exp_Man, 'PUN')
    load('PUN_Pharma_Struct.mat')
    Condition    = PUN_Pharma_Struct;
end

for iMat = 1:length(Materials)
    switch Materials{iMat}
        case 'Muscimol'
            cond1 = strcmp({Condition.Material},  Materials{iMat});
            cond2 = strcmp({Condition.Infusion},  Manipulation);
            cond3 = strcmp({Condition.Histology}, Histology);
            idx   = cond1 & cond2 & cond3 ;
            SubjectRow = Condition(idx);
            [ RewardedWeights_Musc, UnrewardedWeights_Musc, FittedStimulusMeans_Musc,SubjectsID_Musc] = ExtractGLMWeights(SubjectRow);

        case 'Saline'
            cond1 = strcmp({Condition.Material},  Materials{iMat});
            cond2 = strcmp({Condition.Infusion},  Manipulation);
            cond3 = strcmp({Condition.Histology}, Histology);
            idx   = cond1 & cond2 & cond3 ;
            SubjectRow = Condition(idx);
            [ RewardedWeights_Sal, UnrewardedWeights_Sal, FittedStimulusMeans_Sal,SubjectsID_Sal] = ExtractGLMWeights(SubjectRow);
    end
end

RewardedWeights_Sal(size(RewardedWeights_Sal,1)+1,:)           = mean(RewardedWeights_Sal,1);
UnrewardedWeights_Sal(size(UnrewardedWeights_Sal,1)+1,:)       = mean(UnrewardedWeights_Sal,1);
FittedStimulusMeans_Sal(size(FittedStimulusMeans_Sal,1)+1,:)   = mean(FittedStimulusMeans_Sal,1);

RewardedWeights_Musc(size(RewardedWeights_Musc,1)+1,:)           = mean(RewardedWeights_Musc,1);
UnrewardedWeights_Musc(size(UnrewardedWeights_Musc,1)+1,:)       = mean(UnrewardedWeights_Musc,1);
FittedStimulusMeans_Musc(size(FittedStimulusMeans_Musc,1)+1,:)   = mean(FittedStimulusMeans_Musc,1);

%% Plot history weights

figure
xaxis = TrialsInPast;

subplot(1,3,1);
for iDataset=1:length(SubjectRow)
    p1 = plot(xaxis(~isnan(RewardedWeights_Musc(iDataset,:))),RewardedWeights_Musc(iDataset,~isnan(RewardedWeights_Musc(iDataset,:))),'b--');
    hold on;
    plot(xaxis(~isnan(RewardedWeights_Musc(end,:))),RewardedWeights_Musc(end,~isnan(RewardedWeights_Musc(end,:))),'b-','LineWidth',2)
    hold on;

    p2 = plot(xaxis(~isnan(UnrewardedWeights_Musc(iDataset,:))),UnrewardedWeights_Musc(iDataset,~isnan(UnrewardedWeights_Musc(iDataset,:))),'r--');
    hold on;
    plot(xaxis(~isnan(UnrewardedWeights_Musc(end,:))),UnrewardedWeights_Musc(end,~isnan(UnrewardedWeights_Musc(end,:))),'r-','LineWidth',2)
    hold on
end

xlabel('Trials in the past')
ylabel('Weights')
title('Influence of outcome history on current choice (Muscimol)')
legend([p1 p2],{'Reward', 'TimeOut'})
axis square
ylim ([-0.2, 1.5])
xlim ([0.75, 4.25])

subplot(1,3,2);
for iDataset=1:length(SubjectRow)
    p1 = plot(xaxis(~isnan(RewardedWeights_Sal(iDataset,:))),RewardedWeights_Sal(iDataset,~isnan(RewardedWeights_Musc(iDataset,:))),'b--');
    hold on;
    plot(xaxis(~isnan(RewardedWeights_Sal(end,:))),RewardedWeights_Sal(end,~isnan(RewardedWeights_Musc(end,:))),'b-','LineWidth',2)
    hold on;

    p2 = plot(xaxis(~isnan(UnrewardedWeights_Sal(iDataset,:))),UnrewardedWeights_Sal(iDataset,~isnan(UnrewardedWeights_Sal(iDataset,:))),'r--');
    hold on;
    plot(xaxis(~isnan(UnrewardedWeights_Sal(end,:))),UnrewardedWeights_Sal(end,~isnan(UnrewardedWeights_Sal(end,:))),'r-','LineWidth',2)
    hold on
end

title('Influence of outcome history on current choice (Saline)')
legend([p1 p2],{'Reward', 'TimeOut'})
axis square
ylim([-0.2, 1.5])
xlim([0.75, 4.25])

subplot(1,3,3);
for iDataset=1:length(SubjectRow)
    p1 = plot(xaxis(~isnan(RewardedWeights_Musc(iDataset,:))),RewardedWeights_Musc(iDataset,~isnan(RewardedWeights_Musc(iDataset,:))),'--','Color',[0.9290 0.6940 0.1250]);
    hold on;
    plot(xaxis(~isnan(RewardedWeights_Musc(end,:))),RewardedWeights_Musc(end,~isnan(RewardedWeights_Musc(end,:))),'-','LineWidth',2,'Color',[0.9290 0.6940 0.1250])
    hold on;

    p2 = plot(xaxis(~isnan(RewardedWeights_Sal(iDataset,:))),RewardedWeights_Sal(iDataset,~isnan(RewardedWeights_Musc(iDataset,:))),'k--');
    hold on;
    plot(xaxis(~isnan(RewardedWeights_Sal(end,:))),RewardedWeights_Sal(end,~isnan(RewardedWeights_Musc(end,:))),'k-','LineWidth',2)
    hold on;
end
legend([p1 p2],{'Muscimol', 'Saline'})
axis square
ylim([-0.2, 1.5])
xlim([ 0.75, 4.25])
title('Influence of reward history on current choice')

%% Stats: LME
Weights1       = [RewardedWeights_Musc(1:end-1,1); RewardedWeights_Sal(1:end-1,1)];
Weights2       = [RewardedWeights_Musc(1:end-1,2); RewardedWeights_Sal(1:end-1,2)];
Weights3       = [RewardedWeights_Musc(1:end-1,3); RewardedWeights_Sal(1:end-1,3)];
Weights4       = [RewardedWeights_Musc(1:end-1,4); RewardedWeights_Sal(1:end-1,4)];

Subjects = [SubjectsID_Musc;SubjectsID_Sal];
InactivationStriatum = [ones(length(RewardedWeights_Musc)-1,1);zeros(length(RewardedWeights_Sal)-1,1)];

% Generate Table
VariableNames = {'W1','W2','W3','W4','Subjects', 'InactivationStriatum'};
tbl           = table( Weights1, Weights2, Weights3, Weights4,...
    categorical(Subjects),categorical(InactivationStriatum), 'VariableNames',VariableNames);

% Test hypotheses
% 1) W1 affected by InactivationStriatum?
% Fit Model
lme1 = fitlme(tbl,'W1 ~ 1 + InactivationStriatum + (1|Subjects)')
% Plot results
W1    = table2array(tbl(:,1));
Pharma  = double(table2array(tbl(:,6)))-1;
RatID   = double(table2array(tbl(:,5)));
nrats   = numel(unique(RatID));
figure
colors = lines(nrats);
subplot(1,4,1)
boxplot(W1,Pharma); hold on
for i = 1:nrats,for j = 1:2
        plot(j+0.3+rand*0.1,W1(RatID==i & Pharma==j-1),'.','Color',colors(i,:))
end,end
axis([.5,2.5,0,1.5]),ylabel('Weight t-1')
set(gca,'XTick',1:2,'XTickLabel',{'Saline','Musc'})

% 2) W2 affected by InactivationStriatum?
% Fit Model
lme2 = fitlme(tbl,'W2 ~ 1 + InactivationStriatum + (1|Subjects)')
% Plot results
W2    = table2array(tbl(:,2));
Pharma  = double(table2array(tbl(:,6)))-1;
RatID   = double(table2array(tbl(:,5)));
nrats   = numel(unique(RatID));
colors = lines(nrats);
subplot(1,4,2)
boxplot(W2,Pharma); hold on
for i = 1:nrats,for j = 1:2
        plot(j+0.3+rand*0.1,W2(RatID==i & Pharma==j-1),'.','Color',colors(i,:))
end,end
axis([.5,2.5,0,1.5]),ylabel('Weight t-2')
set(gca,'XTick',1:2,'XTickLabel',{'Saline','Musc'})

% 3) W1 affected by InactivationStriatum?
% Fit Model
lme3 = fitlme(tbl,'W3 ~ 1 + InactivationStriatum + (1|Subjects)')
% Plot results
W3    = table2array(tbl(:,3));
Pharma  = double(table2array(tbl(:,6)))-1;
RatID   = double(table2array(tbl(:,5)));
nrats   = numel(unique(RatID));
colors = lines(nrats);
subplot(1,4,3)
boxplot(W3,Pharma); hold on
for i = 1:nrats,for j = 1:2
        plot(j+0.3+rand*0.1,W3(RatID==i & Pharma==j-1),'.','Color',colors(i,:))
end,end
axis([.5,2.5,0,1.5]),ylabel('Weight t-3')
set(gca,'XTick',1:2,'XTickLabel',{'Saline','Musc'})

% 1) W4 affected by InactivationStriatum?
% Fit Model
lme4 = fitlme(tbl,'W4 ~ 1 + InactivationStriatum + (1|Subjects)')
% Plot results
W4    = table2array(tbl(:,4));
Pharma  = double(table2array(tbl(:,6)))-1;
RatID   = double(table2array(tbl(:,5)));
nrats   = numel(unique(RatID));
colors = lines(nrats);
subplot(1,4,4)
boxplot(W4,Pharma); hold on
for i = 1:nrats,for j = 1:2
        plot(j+0.3+rand*0.1,W4(RatID==i & Pharma==j-1),'.','Color',colors(i,:))
end,end
axis([.5,2.5,0,1.5]),ylabel('Weight t-4')
set(gca,'XTick',1:2,'XTickLabel',{'Saline','Musc'})
%% HELPER FUNCTIONS
%% function [ RewardedWeights, UnrewardedWeights, FittedStimulusMeans, AllSubjectsID] = ExtractGLMWeights(SubjectRow)

function [ RewardedWeights, UnrewardedWeights, FittedStimulusMeans, AllSubjectsID] = ExtractGLMWeights(SubjectRow)
% Choose how you fit the KDB model (default, Model 3a with convergence to
% relative Reward Differences, de la Cuesta Ferrer et al., (2025))
Dataframe     = 0; % for now
TrialsInPast  = [1,2,3,4];
AllSubjectsID = [];
uniqueIDs = unique({SubjectRow.animalID});

for iDataset=1:length(SubjectRow)
    SubjID = find (strcmp(uniqueIDs,SubjectRow(iDataset).animalID) );
    DataMatrix = SubjectRow(iDataset).allBDataKDB ;
    DataMatrix(:,7) = DataMatrix(:,6);
    DataMatrix(:,8) = DataMatrix(:,6);

    OneHotEncoder    = 1;  % 1 for Session by Session Regressor and 2 for Condition by Condition Regressor
    [Regressors,DependentVar,betas, pvalues, SEWeights, VIF] = fitGLM(DataMatrix,OneHotEncoder,Dataframe);
    FittedStimulusMeans(iDataset,:)       = betas(1:6);
    RewardedWeights(iDataset,:)           = betas(7:(7+length(TrialsInPast)-1) );  %After rewarded trial
    UnrewardedWeights(iDataset,:)         = betas(11:(11+length(TrialsInPast)-1)); %After unrewarded trial
    AllSubjectsID                         = [AllSubjectsID;SubjID];
end

end

%% function[Regressors,DependentVar, betas, pvalues, SEWeights, VIF] = fitGLM(DataMatrix,OneHotEncoder, Dataframe)

function[Regressors,DependentVar, betas, pvalues, SEWeights, VIF] = fitGLM(DataMatrix,OneHotEncoder, Dataframe)
%
% This function fits a Generalized Linear Model to the data formatted as
% DataMatrix (including withdrawals). The dependent variable (DependentVar)
% indicates R1 (0) vs R2 (1) response. The regressors used are 1 Current
% Stimulus Evidence 2a RewardHistoryBiases (t-1,t-2,t-3 & t-4) 2b
% UnrewardedHistoryBiases (t-1,t-2,t-3 & t-4), and session-by-session or condition-by-condition regressors 
% if indicated (OneHotEncoder, see below) .

% GLM fitting: We asume that the data comes from a binomial distribution and
% the stretching function (also called link function or 1/link function) is logit
% function. This is also called a logistic regression.
% The regressors are coded from a R2 point of view. Meaning that a 1 means
% a positive tendency towards a R2 response and a -1  a negative one.

% Inputs:

% (1)   DataMatrix in allBDataKDB format
% (2)   Do we include the session by session regressor? 0 =no, 1= yes. If
%       you want to see the effect of the error trials you need 1=yes. This
%       is because in our task error influneces are so small that they you
%       need to clean the stronger session by session correlations that
%       there exist in our dataset so that you can actuall see those.
% (3)   Rats (Dataframe=0) or Pigeons (Dataframe = 2)?


                                         % Luis de la Cuesta Ferrer   11/22


if Dataframe ==2
    ValidTrials   = find(DataMatrix(:,3)~=0);    % For Pigeons
else
    ValidTrials   = not(isnan(DataMatrix(:,3))); % For Rats
end

[I,~] = find(DataMatrix(:,2)==DataMatrix(:,3));
DataMatrix(I,5)=0;
% Which indices you take

AllIndices          = (1:1:length(DataMatrix));
% Taking all indices
IndicesofInterest   = AllIndices;

IndTrialsRewardedR1 = find( DataMatrix(IndicesofInterest,4)~=0 & DataMatrix(IndicesofInterest,3)==1 ) ;
IndTrialsPunishedR1 = find( DataMatrix(IndicesofInterest,4)==0 & DataMatrix(IndicesofInterest,3)==1 ) ;
IndTrialsRewardedR2 = find( DataMatrix(IndicesofInterest,4)~=0 & DataMatrix(IndicesofInterest,3)==2 ) ;
IndTrialsPunishedR2 = find( DataMatrix(IndicesofInterest,4)==0 & DataMatrix(IndicesofInterest,3)==2 ) ;

TrialsInPast = 1;

[LastTrialRewarded,LastTrialPunished]                 = BuildHistoryRegressors(TrialsInPast,DataMatrix, IndTrialsRewardedR1,IndTrialsRewardedR2,IndTrialsPunishedR1,IndTrialsPunishedR2);
[SecondtoLastTrialRewarded,SecondtoLastTrialPunished] = BuildHistoryRegressors(2,DataMatrix, IndTrialsRewardedR1,IndTrialsRewardedR2,IndTrialsPunishedR1,IndTrialsPunishedR2);
[ThirdtoLastTrialRewarded,ThirdtoLastTrialPunished]   = BuildHistoryRegressors(3,DataMatrix, IndTrialsRewardedR1,IndTrialsRewardedR2,IndTrialsPunishedR1,IndTrialsPunishedR2);
[FifthtoLastTrialRewarded,FifthtoLastTrialPunished]   = BuildHistoryRegressors(4,DataMatrix, IndTrialsRewardedR1,IndTrialsRewardedR2,IndTrialsPunishedR1,IndTrialsPunishedR2);

% One-hot encoding (session- or condition-wise).
% One categorical regressor per session that absorbs the session by session
% biases (it is 1 for that session trials and 0 for the rest)

if OneHotEncoder ==1 % Session
    BlockIdentifyer = zeros( length (DataMatrix), max(DataMatrix(:,8)) );

    for iSess = 1:max(DataMatrix(:,8))
        ThisSessionTrialIndices = find (DataMatrix(:,8)==iSess);
        BlockIdentifyer(ThisSessionTrialIndices,iSess) = 1;
    end
elseif OneHotEncoder ==2 % Condition

    BlockIdentifyer = zeros( length (DataMatrix), max(DataMatrix(:,6)) );

    for iCond = 1:max(DataMatrix(:,6))
        ThisConditionTrialIndices = find (DataMatrix(:,6)==iCond);
        BlockIdentifyer(ThisConditionTrialIndices,iCond) = 1;
    end
end
% Build regressors
% 1Current Stimulus Evidence (Dummy coded)

CurrentStimulus     = zeros(max(DataMatrix(:,1)),size(DataMatrix,1))';
for iStim = 1:max(DataMatrix(:,1))
    CurrentStimulus(DataMatrix(:,1)==iStim,iStim)=1;
end

% 2Y
DependentVar = (DataMatrix(:,3)-1);

% 3 Outcome history
if OneHotEncoder
    History_Regressors = [LastTrialRewarded(:,1),SecondtoLastTrialRewarded(:,1),ThirdtoLastTrialRewarded(:,1),FifthtoLastTrialRewarded(:,1),...
        LastTrialPunished(:,1), SecondtoLastTrialPunished(:,1),ThirdtoLastTrialPunished(:,1),FifthtoLastTrialPunished(:,1),BlockIdentifyer(:,2:end)];
else
    History_Regressors = [LastTrialRewarded(:,1),SecondtoLastTrialRewarded(:,1),ThirdtoLastTrialRewarded(:,1),FifthtoLastTrialRewarded(:,1),...
        LastTrialPunished(:,1), SecondtoLastTrialPunished(:,1),ThirdtoLastTrialPunished(:,1),FifthtoLastTrialPunished(:,1)];
end

% 4a After effect module
% AfterEffect = zeros(1,size(DataMatrix,1));
% AfterEffect(2:end) = CurrentStimulus(1:end-1); % CurrentStimulus used to
% be the identity. Now it is a matrix dummy coding it.

% 5Regressors = [];

Regressors                  = [CurrentStimulus,History_Regressors];
Regressors                  = Regressors(ValidTrials,:);
DependentVar                = DependentVar(ValidTrials);


[b,dev,stats]               = glmfit(Regressors,DependentVar,'binomial','link','logit','Constant','off');

betas     = stats.beta;
SEWeights = stats.se;
pvalues   = stats.p;

% Variance inflation coefficients (to check for colinearity of regressors)

%vif() computes variance inflation coefficients
%VIFs are also the diagonal elements of the inverse of the correlation matrix [1], a convenient result that eliminates the need to set up the various regressions
%[1] Belsley, D. A., E. Kuh, and R. E. Welsch. Regression Diagnostics. Hoboken, NJ: John Wiley & Sons, 1980.

R0 = corrcoef(Regressors); % correlation matrix
VIF  = diag(inv(R0))';
end

%% function[LastTrialRewarded,LastTrialPunished] = BuildHistoryRegressors(TrialsInPast,allBDataKDB, IndTrialsRewardedR1,IndTrialsRewardedR2,IndTrialsPunishedR1,IndTrialsPunishedR2)

function[LastTrialRewarded,LastTrialPunished] = BuildHistoryRegressors(TrialsInPast,allBDataKDB, IndTrialsRewardedR1,IndTrialsRewardedR2,IndTrialsPunishedR1,IndTrialsPunishedR2)
 % This function builds the regressors of the influence of a given
 % outcome positive and negative for the response
 % specified at trial = TrialInPast to investigate its effect on 
 % the current decisionin the current decision. It needs as input
 % IndTrialsRewardedR1/R2 and IndTrialsPunishedR1/R2 .
 
 %                                              Luis de la Cuesta 10/2022
 


    LastTrialRewarded = zeros(1,size(allBDataKDB,1)+TrialsInPast);
    LastTrialPunished = zeros(1,size(allBDataKDB,1)+TrialsInPast);

    LastTrialRewarded(1,IndTrialsRewardedR1+TrialsInPast) =-1; %Response 1 Rewarded trials            %  A note on the regressors signs: If you give the same sign to R1 correct and R1 incorrect
    LastTrialRewarded(1,IndTrialsRewardedR2+TrialsInPast) =1; %Response 2 Rewarded trials                you would expect negative regressors for the unrewarded outcomes. This visually makes 
                                                                                                      %  more sense but clashes with our negative learning rates interpretation of the error-based
    LastTrialPunished(1,IndTrialsPunishedR1+TrialsInPast) =-1; %Response 1 Punished trials             %  models.
    LastTrialPunished(1,IndTrialsPunishedR2+TrialsInPast) =1; %Response 2 Punished trials

    LastTrialRewarded= LastTrialRewarded(:,1:length(LastTrialRewarded)-TrialsInPast)'; %reformatting of the matrix
    LastTrialPunished= LastTrialPunished(:,1:length(LastTrialPunished)-TrialsInPast)'; %reformatting of the matrix
    

end

 
