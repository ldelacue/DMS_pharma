%% KDB_fit_pharma_DMS
% Needs kdbfit3x (Note than to prevent shitty fits of individual sessions I restrict gridsearch of gamma from 0.5-1 within kdbfit3x.
% It is unreasonable to have gammas<0.5 though they usually occur when fitting inidvidual sessions). In addition, i suppressed plotting in kdbfit3x, by in line 255, setting plotting =0. 
%
% First fits KDB model and then runs LME model to assess significance. Chosen model
% IR-RD in de la Cuesta et al., 2025 (Integrate Rewards with convergence to steady-state defined by Relative reward Differences) 
% So far it cannot fit the Punishment (PUN) dataset with kidbfit3x although it asks you to provide which dataset you want to fit: RP or PUN 

                                                                                % Luis de la Cuesta, 12-2025
clear all  
close all
Exp_Man      = 'RP';
Histology    = 'Both';
Manipulation = 'Bilateral';
Materials    = {'Muscimol','Saline'};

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
        [ AllLR_Musc, Allgammas_Musc,Allc_Musc, AllSubjectsID_Musc ] = ExtractFittedParameters(SubjectRow);
       
        case 'Saline'
        cond1 = strcmp({Condition.Material},  Materials{iMat});
        cond2 = strcmp({Condition.Infusion},  Manipulation);
        cond3 = strcmp({Condition.Histology}, Histology);
        idx   = cond1 & cond2 & cond3 ;
        SubjectRow = Condition(idx);
        [ AllLR_Sal, Allgammas_Sal, Allc_Sal, AllSubjectsID_Sal ] = ExtractFittedParameters(SubjectRow);
    end
end
close all
%% Fit LME
LR       = [AllLR_Musc; AllLR_Sal]; %Learning rates
Gammas   = [Allgammas_Musc;Allgammas_Sal];
Subjects = [AllSubjectsID_Musc;AllSubjectsID_Sal];
Criteria = [Allc_Musc;Allc_Sal];
InactivationStriatum = [ones(length(AllLR_Musc),1);zeros(length(AllLR_Sal),1)];

% Generate Table
VariableNames = {'LR','Gammas','Subjects', 'InactivationStriatum','Criteria'};
tbl           = table( LR, Gammas, categorical(Subjects),categorical(InactivationStriatum), Criteria, 'VariableNames',VariableNames);

% Test hypotheses 
% 1) LR affected by InactivationStriatum?
% Fit Model
lme1 = fitlme(tbl,'LR ~ 1 + InactivationStriatum + (1|Subjects)')
% Plot results
LR    = table2array(tbl(:,1));
Pharma  = double(table2array(tbl(:,4)))-1;
RatID   = double(table2array(tbl(:,3)));
nrats   = numel(unique(RatID));
figure
colors = lines(nrats);
subplot(1,2,1)
boxplot(LR,Pharma); hold on
for i = 1:nrats,for j = 1:2
  plot(j+0.3+rand*0.1,LR(RatID==i & Pharma==j-1),'.','Color',colors(i,:))
end,end
axis([.5,2.5,0,1]),ylabel('Delta (KDB)')
set(gca,'XTick',1:2,'XTickLabel',{'Saline','Musc'})

% 2) gamma affected by InactivationStriatum?
% Fit Model
lme2 = fitlme(tbl,'Gammas ~ 1 + InactivationStriatum + (1|Subjects)')
% Plot results
Gammas    = table2array(tbl(:,2));
Pharma  = double(table2array(tbl(:,4)))-1;
Subjects  = double(table2array(tbl(:,3)));
nrats   = numel(unique(Subjects));
%figure
colors = lines(nrats);
subplot(1,2,2)
boxplot(Gammas,Pharma); hold on
for i = 1:nrats,for j = 1:2
  plot(j+0.3+rand*0.1,Gammas(Subjects==i & Pharma==j-1),'.','Color',colors(i,:))
end,end
axis([.5,2.5,0,1]),ylabel('Gamma (KDB)')
set(gca,'XTick',1:2,'XTickLabel',{'Saline','Musc'})



%% HELPER FUNCTIONS
%
function [ AllLR, Allgammas, Allc, AllSubjectsID ] = ExtractFittedParameters(SubjectRow)
% Choose how you fit the KDB model (default, Model 3a with convergence to
% relative Reward Differences, de la Cuesta Ferrer et al., (2025))
no_update_no_pullback      = 1;
%no_update_no_pullback      = 0; % For classic income-based model: provides similar results

Model                      = 'model 3a';
AllLR      = [];
Allgammas  = [];
AllSubjectsID = [];
Allc       = [];
uniqueIDs = unique({SubjectRow.animalID});

for iSubj = 1:length(SubjectRow)
    SubjID = find (strcmp(uniqueIDs,SubjectRow(iSubj).animalID) );
    Datamatrix_KDB = SubjectRow(iSubj).allBDataKDB;
    Datamatrix = SubjectRow(iSubj).allBData;
    for iSess = 1:max(Datamatrix_KDB(:,6))
        ThisSessionmatrix_KDB      = Datamatrix_KDB( Datamatrix_KDB(:,6) == iSess,:);
        ThisSessionmatrix_KDB(:,6) = 1;
        ThisSessionmatrix_KDB(:,7) = 1;
        [w_3a_RD(iSess,:),nll,A,param_3a_RD(iSess,:),cval,pS2,BIC_3a_RD(iSess)] = kdbfit3x(ThisSessionmatrix_KDB,Model,[],[],[],[],[],'experienced',no_update_no_pullback);
    end
    Allc          = [Allc;mean(w_3a_RD(:,1:6),2)];
    AllLR         = [AllLR;w_3a_RD(:,end)];Allgammas = [Allgammas;param_3a_RD];
    AllSubjectsID = [AllSubjectsID;SubjID*ones(length(param_3a_RD),1)];
end
end
