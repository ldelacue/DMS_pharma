% SubjectBlocks_pharma_DMS

% Plot the data of individual subjects (TD01-TD07) in a given experimental
% condition (RP/PUN).

%                                               Luis de la Cuesta 12/2025

clear all
close all
%% load dataset (individual subject, exp. manipulation and opto ephoc)

Exp_Man = 'PUN';
if strcmp(Exp_Man, 'RP')
load('RP_Pharma_Struct.mat')
Condition    = RP_Pharma_Struct;
Punishment   = 0;
elseif strcmp(Exp_Man, 'PUN')
load('PUN_Pharma_Struct.mat')
Condition    = PUN_Pharma_Struct;
Punishment   = 1;
end

Manipulation = 'Bilateral';
BiasOrder    = {'A','B'}; 
animalID     =  'TD03'; % SELECT SUBJECT

BlockChanges         = [120, 270, 420, 540];                  % (global variables: these variables do not change)
BlockLengths         = [120, 150, 150, 120  ];
ProgrammedFirstTrialInBlock    = [1,  121,  271, 421];                  % Blocks are session divisions in which  an experimental variable is manipulated (in this case we manipulate RP1 and RP2 blockwise)
ProgrammedFirstTrialInSubBlock = [1,31,61,91,121,151,181,211,241,271,301,331,361,391,421,451,481,511]; % SubBlocks are datachunks of 60 trials. Normally, there are 3 subblocks per block. Each subblock will constitute a data point.

if strcmp(Exp_Man,'RP')
%Muscimol A
cond1 = strcmp({Condition.BiasOrder}, 'A');
cond2 = strcmp({Condition.Material}, 'Muscimol');
cond3 = strcmp({Condition.animalID}, animalID);
cond4 = strcmp({Condition.Infusion}, Manipulation);
idx = cond1 & cond2 & cond3 & cond4;
matchingRow = Condition(idx);
Muscimol_A_allBData = matchingRow.allBData;
Muscimol_A_allBDataKDB = matchingRow.allBDataKDB;

%Muscimol B
cond1 = strcmp({Condition.BiasOrder}, 'B');
cond2 = strcmp({Condition.Material}, 'Muscimol');
cond3 = strcmp({Condition.animalID}, animalID);
cond4 = strcmp({Condition.Infusion}, Manipulation);
idx = cond1 & cond2 & cond3 & cond4;
matchingRow = Condition(idx);
Muscimol_B_allBData = matchingRow.allBData;
Muscimol_B_allBDataKDB = matchingRow.allBData;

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
idx = cond1 & cond2 & cond3 & cond4;
matchingRow = Condition(idx);

Saline_B_allBData = matchingRow.allBData;
Saline_B_allBDataKDB = matchingRow.allBDataKDB;

elseif strcmp(Exp_Man,'PUN')
    %Muscimol
    cond1 = strcmp({Condition.Material}, 'Muscimol');
    cond2 = strcmp({Condition.animalID}, animalID);
    cond3 = strcmp({Condition.Infusion}, Manipulation);
    idx = cond1 & cond2 & cond3 ;
    matchingRow = Condition(idx);
    Muscimol_allBData = matchingRow.allBData;
    Muscimol_allBDataKDB = matchingRow.allBDataKDB;

    %Saline
    cond1 = strcmp({Condition.Material}, 'Saline');
    cond2 = strcmp({Condition.animalID}, animalID);
    cond3 = strcmp({Condition.Infusion}, Manipulation);
    idx = cond1 & cond2 & cond3 ;
    matchingRow = Condition(idx);
    Saline_allBData = matchingRow.allBData;
    Saline_allBDataKDB = matchingRow.allBDataKDB;
end
%% Now lets compute some blockwise metrics of each session

if strcmp(Exp_Man,'RP')
[AllPR2_Sess_Muscimol_A,Allcriterions_Sess_Muscimol_A,Alldprimes_Sess_Muscimol_A,AllResponseTimeR1_Sess_Muscimol_A,AllResponseTimeR2_Sess_Muscimol_A]=compute_blockwise_metrics(Muscimol_A_allBData,Muscimol_A_allBDataKDB);
[AllPR2_Sess_Muscimol_B,Allcriterions_Sess_Muscimol_B,Alldprimes_Sess_Muscimol_B,AllResponseTimeR1_Sess_Muscimol_B,AllResponseTimeR2_Sess_Muscimol_B]=compute_blockwise_metrics(Muscimol_B_allBData,Muscimol_B_allBDataKDB);
[AllPR2_Sess_Saline_A,Allcriterions_Sess_Saline_A,Alldprimes_Sess_Saline_A,AllResponseTimeR1_Sess_Saline_A,AllResponseTimeR2_Sess_Saline_A]=compute_blockwise_metrics(Saline_A_allBData,Saline_A_allBDataKDB);
[AllPR2_Sess_Saline_B,Allcriterions_Sess_Saline_B,Alldprimes_Sess_Saline_B,AllResponseTimeR1_Sess_Saline_B,AllResponseTimeR2_Sess_Saline_B]=compute_blockwise_metrics(Saline_B_allBData,Saline_B_allBDataKDB);

elseif strcmp(Exp_Man,'PUN')
[AllPR2_Sess_Muscimol,Allcriterions_Sess_Muscimol,Alldprimes_Sess_Muscimol,AllResponseTimeR1_Sess_Muscimol,AllResponseTimeR2_Sess_Muscimol]=compute_blockwise_metrics(Muscimol_allBData,Muscimol_allBDataKDB);
[AllPR2_Sess_Saline,Allcriterions_Sess_Saline,Alldprimes_Sess_Saline,AllResponseTimeR1_Sess_Saline,AllResponseTimeR2_Sess_Saline]=compute_blockwise_metrics(Saline_allBData,Saline_allBDataKDB);
end



%% Last variables before Plotting
if strcmp(Exp_Man,'RP')
AllPR2_Sess_Muscimol_A(end+1,:)   =  mean(AllPR2_Sess_Muscimol_A,1);
AllPR2_Sess_Muscimol_B(end+1,:)   =  mean(AllPR2_Sess_Muscimol_B,1);
AllPR2_Sess_Saline_A(end+1,:)     =  mean(AllPR2_Sess_Saline_A,1);
AllPR2_Sess_Saline_B(end+1,:)     =  mean(AllPR2_Sess_Saline_B,1);
AllResponseTimeR1_Sess_Saline_A(end+1,:)   =  mean(AllResponseTimeR1_Sess_Saline_A,1);
AllResponseTimeR1_Sess_Saline_B(end+1,:)   =  mean(AllResponseTimeR1_Sess_Saline_B,1);
AllResponseTimeR2_Sess_Saline_A(end+1,:)   =  mean(AllResponseTimeR2_Sess_Saline_A,1);
AllResponseTimeR2_Sess_Saline_B(end+1,:)   =  mean(AllResponseTimeR2_Sess_Saline_B,1);
AllResponseTimeR1_Sess_Muscimol_A(end+1,:) =  mean(AllResponseTimeR1_Sess_Muscimol_A,1);
AllResponseTimeR1_Sess_Muscimol_B(end+1,:) =  mean(AllResponseTimeR1_Sess_Muscimol_B,1);
AllResponseTimeR2_Sess_Muscimol_A(end+1,:) =  mean(AllResponseTimeR2_Sess_Muscimol_A,1);
AllResponseTimeR2_Sess_Muscimol_B(end+1,:) =  mean(AllResponseTimeR2_Sess_Muscimol_B,1);
Alldprimes_Sess_Muscimol_A(end+1,:)   =  mean(Alldprimes_Sess_Muscimol_A,1);
Alldprimes_Sess_Muscimol_B(end+1,:)   =  mean(Alldprimes_Sess_Muscimol_B,1);
Alldprimes_Sess_Saline_A(end+1,:)     =  mean(Alldprimes_Sess_Saline_A,1);
Alldprimes_Sess_Saline_B(end+1,:)     =  mean(Alldprimes_Sess_Saline_B,1);

elseif strcmp(Exp_Man,'PUN')
AllPR2_Sess_Muscimol(end+1,:)   =  mean(AllPR2_Sess_Muscimol,1);
AllPR2_Sess_Saline(end+1,:)     =  mean(AllPR2_Sess_Saline,1);
AllResponseTimeR1_Sess_Saline(end+1,:) =  mean(AllResponseTimeR1_Sess_Saline,1);
AllResponseTimeR2_Sess_Saline(end+1,:) =  mean(AllResponseTimeR2_Sess_Saline,1);
AllResponseTimeR1_Sess_Muscimol(end+1,:) =  mean(AllResponseTimeR1_Sess_Muscimol,1);
AllResponseTimeR2_Sess_Muscimol(end+1,:) =  mean(AllResponseTimeR2_Sess_Muscimol,1);
Alldprimes_Sess_Muscimol(end+1,:)   =  mean(Alldprimes_Sess_Muscimol,1);
Alldprimes_Sess_Saline(end+1,:)     =  mean(Alldprimes_Sess_Saline,1);
end

SubBlockxaxis      = ProgrammedFirstTrialInSubBlock + 15  ;
LabelConditions    = 1;
%% Plotting
blue= [0 0.4470 0.7410];
orange=   [0.8500 0.3250 0.0980];


if LabelConditions
    BlockContingenciesStringA = {'.5 : .5','.8 : .2','.2 : .8','.5 : .5'};
    BlockContingenciesStringB = {'.5 : .5','.2 : .8','.8 : .2','.5 : .5'};
    BlockContingenciesString_PunA = {'.7 : .7','.7  : .7P','.7 : .7','.7P : .7 ','.7 : .7'};
    BlockContingenciesString_PunB = {'.7 : .7','.7P : .7' ,'.7 : .7','.7 : .7 P','.7 : .7'};
end

figure
if strcmp (Exp_Man,'RP')
ax = arrayfun( @(i) subplot(2,2,i,'NextPlot','add','Box','on'), [1:4] );
     arrayfun( @(i) xline( ax(1), BlockChanges(i)+0.5,'--k'), [1:length(BlockChanges)-1] );                                  % Plot PR2 for Block 3 stimulation
     arrayfun( @(i) plot( ax(1), SubBlockxaxis, AllPR2_Sess_Muscimol_A(1:end-1,:),'Color',[0.9290 0.6940 0.1250] ), [1:2] )     % Plot individual sessions
p1 = arrayfun( @(i) plot( ax(1), SubBlockxaxis, AllPR2_Sess_Muscimol_A(end,:),'-','Color',[0.9290 0.6940 0.1250],'LineWidth',3), [1:2] );                                   % Plot mean PR2
     arrayfun( @(i) plot( ax(1), SubBlockxaxis, AllPR2_Sess_Saline_A(1:end-1,:),'k-'), [1:2] )     % Plot individual sessions
p2 = arrayfun( @(i) plot( ax(1), SubBlockxaxis, AllPR2_Sess_Saline_A(end,:),'k-','LineWidth',3), [1:2] );                                   % Plot mean PR2

arrayfun( @(i) axis( ax(1), [0 600 0.00 1.00]), [1:2]);

arrayfun( @(i) xticks(ax(1), 0:200:800), [1:2]);

if LabelConditions
    arrayfun( @(i) text( ax(1),ProgrammedFirstTrialInBlock(1),0.9*ones(1,length(ProgrammedFirstTrialInBlock(1))),BlockContingenciesStringA(1),'FontSize',14), [1:2]); % adding condition labels in the top. One line for the (1) first, (2) middle and (3) last
    arrayfun( @(i) text( ax(1),ProgrammedFirstTrialInBlock(2:end-1)+60,0.9*ones(1,length(ProgrammedFirstTrialInBlock(2:end-1))),BlockContingenciesStringA(2:end-1),'FontSize',14), [1:2]);
    arrayfun( @(i) text( ax(1),ProgrammedFirstTrialInBlock(end)+30,0.9*ones(1,length(ProgrammedFirstTrialInBlock(end))),BlockContingenciesStringA(end),'FontSize',14), [1:2]);
end
title(ax(1),'C1-better first')
a = get(gca,'XTickLabel');
b = get(gca,'YTickLabel');
ylabel(ax(1),'PR2','fontsize',12)

     arrayfun( @(i) xline( ax(2), BlockChanges(i)+0.5,'--k'), [1:length(BlockChanges)-1] );                                  % Plot PR2 for Block 3 stimulation
     arrayfun( @(i) plot( ax(2), SubBlockxaxis, AllPR2_Sess_Muscimol_B(1:end-1,:),'Color',[0.9290 0.6940 0.1250] ), [1:2] )                 % Plot individual sessions
p1 = arrayfun( @(i) plot( ax(2), SubBlockxaxis, AllPR2_Sess_Muscimol_B(end,:),'-','Color',[0.9290 0.6940 0.1250],'LineWidth',3), [1:2] );   % Plot mean PR2
     arrayfun( @(i) plot( ax(2), SubBlockxaxis, AllPR2_Sess_Saline_B(1:end-1,:),'k-' ), [1:2] )               % Plot individual sessions
p2 = arrayfun( @(i) plot( ax(2), SubBlockxaxis, AllPR2_Sess_Saline_B(end,:),'k-','LineWidth',3), [1:2] );                                   % Plot mean PR2

     arrayfun( @(i) axis( ax(2), [0 600 0.00 1.00]), [1:2]);

if LabelConditions
    arrayfun( @(i) text( ax(2),ProgrammedFirstTrialInBlock(1),0.9*ones(1,length(ProgrammedFirstTrialInBlock(1))),BlockContingenciesStringB(1),'FontSize',14), [1:2]); % adding condition labels in the top. One line for the (1) first, (2) middle and (3) last
    arrayfun( @(i) text( ax(2),ProgrammedFirstTrialInBlock(2:end-1)+60,0.9*ones(1,length(ProgrammedFirstTrialInBlock(2:end-1))),BlockContingenciesStringB(2:end-1),'FontSize',14), [1:2]);
    arrayfun( @(i) text( ax(2),ProgrammedFirstTrialInBlock(end)+30,0.9*ones(1,length(ProgrammedFirstTrialInBlock(end))),BlockContingenciesStringB(end),'FontSize',14), [1:2]);
end
title(ax(2),'C2-better first')

     arrayfun( @(i) xline( ax(3), BlockChanges(i)+0.5,'--k'), [1:length(BlockChanges)-1] );                                  % Plot PR2 for Block 3 stimulation
     arrayfun( @(i) plot( ax(3), SubBlockxaxis, AllResponseTimeR1_Sess_Saline_A(end,:),'k*-','LineWidth',3), [1:2] );                                   % Plot mean PR2
     arrayfun( @(i) plot( ax(3), SubBlockxaxis, AllResponseTimeR2_Sess_Saline_A(end,:),'k-','LineWidth',3), [1:2] );                                   % Plot mean PR2
     arrayfun( @(i) plot( ax(3), SubBlockxaxis, AllResponseTimeR1_Sess_Muscimol_A(end,:),'*-','Color',[0.9290 0.6940 0.1250],'LineWidth',3), [1:2] );                                   % Plot mean PR2
     arrayfun( @(i) plot( ax(3), SubBlockxaxis, AllResponseTimeR2_Sess_Muscimol_A(end,:),'-','Color',[0.9290 0.6940 0.1250],'LineWidth',3), [1:2] );                          
   
     arrayfun( @(i) axis( ax(3), [0 600 0 2]), [1:2]);
     arrayfun( @(i) xticks(ax(3), 0:200:800), [1:2]);

if LabelConditions
    arrayfun( @(i) text( ax(3),ProgrammedFirstTrialInBlock(1),1.75*ones(1,length(ProgrammedFirstTrialInBlock(1))),BlockContingenciesStringA(1),'FontSize',14), [1:2]); % adding condition labels in the top. One line for the (1) first, (2) middle and (3) last
    arrayfun( @(i) text( ax(3),ProgrammedFirstTrialInBlock(2:end-1)+60,1.75*ones(1,length(ProgrammedFirstTrialInBlock(2:end-1))),BlockContingenciesStringA(2:end-1),'FontSize',14), [1:2]);
    arrayfun( @(i) text( ax(3),ProgrammedFirstTrialInBlock(end)+30,1.75*ones(1,length(ProgrammedFirstTrialInBlock(end))),BlockContingenciesStringA(end),'FontSize',14), [1:2]);
end

a = get(gca,'XTickLabel');
b = get(gca,'YTickLabel');
ylabel(ax(3),'RT (s)','fontsize',12)

     arrayfun( @(i) xline( ax(4), BlockChanges(i)+0.5,'--k'), [1:length(BlockChanges)-1] );                                  % Plot PR2 for Block 3 stimulation
p1 = arrayfun( @(i) plot( ax(4), SubBlockxaxis, AllResponseTimeR1_Sess_Saline_B(end,:),'k*-','LineWidth',3), [1:2] );                                   % Plot mean PR2
p2 = arrayfun( @(i) plot( ax(4), SubBlockxaxis, AllResponseTimeR2_Sess_Saline_B(end,:),'k-','LineWidth',3), [1:2] );                                   % Plot mean PR2
p3 = arrayfun( @(i) plot( ax(4), SubBlockxaxis, AllResponseTimeR1_Sess_Muscimol_B(end,:),'*-','Color',[0.9290 0.6940 0.1250],'LineWidth',3), [1:2] );                                   % Plot mean PR2
p4 = arrayfun( @(i) plot( ax(4), SubBlockxaxis, AllResponseTimeR2_Sess_Muscimol_B(end,:),'-','Color',[0.9290 0.6940 0.1250],'LineWidth',3), [1:2] );                    

    arrayfun( @(i) axis( ax(4), [0 600 0 2]), [1:2]);

if LabelConditions
    arrayfun( @(i) text( ax(4),ProgrammedFirstTrialInBlock(1),1.75*ones(1,length(ProgrammedFirstTrialInBlock(1))),BlockContingenciesStringB(1),'FontSize',14), [1:2]); % adding condition labels in the top. One line for the (1) first, (2) middle and (3) last
    arrayfun( @(i) text( ax(4),ProgrammedFirstTrialInBlock(2:end-1)+60,1.75*ones(1,length(ProgrammedFirstTrialInBlock(2:end-1))),BlockContingenciesStringB(2:end-1),'FontSize',14), [1:2]);
    arrayfun( @(i) text( ax(4),ProgrammedFirstTrialInBlock(end)+30,1.75*ones(1,length(ProgrammedFirstTrialInBlock(end))),BlockContingenciesStringB(end),'FontSize',14), [1:2]);
end

legend (ax(4),[p1(1) p2(1) p3(1) p4(1)], 'Saline R1','Saline R2','Muscimol R1','Muscimol R2','Location','southwest','FontSize',14)
xlabel (ax(4),'Trial Nr')

elseif strcmp (Exp_Man,'PUN') % Punishment
LabelConditions = 0;
ax = arrayfun( @(i) subplot(2,1,i,'NextPlot','add','Box','on'), [1:2] );
     arrayfun( @(i) xline( ax(1), BlockChanges(i)+0.5,'--k'), [1:length(BlockChanges)-1] );                                  % Plot PR2 for Block 3 stimulation
     arrayfun( @(i) plot( ax(1), SubBlockxaxis, AllPR2_Sess_Muscimol(1:end-1,:),'Color',[0.9290 0.6940 0.1250] ), [1:2] )     % Plot individual sessions
     arrayfun( @(i) plot( ax(1), SubBlockxaxis, AllPR2_Sess_Muscimol(end,:),'-','Color',[0.9290 0.6940 0.1250],'LineWidth',3), [1:2] );                                   % Plot mean PR2
     arrayfun( @(i) plot( ax(1), SubBlockxaxis, AllPR2_Sess_Saline(1:end-1,:),'k-'), [1:2] )     % Plot individual sessions
     arrayfun( @(i) plot( ax(1), SubBlockxaxis, AllPR2_Sess_Saline(end,:),'k-','LineWidth',3), [1:2] );                                   % Plot mean PR2

arrayfun( @(i) axis( ax(1), [0 600 0 1]), [1:2]);
arrayfun( @(i) xticks(ax(1), 0:200:800), [1:2]);

if LabelConditions
    arrayfun( @(i) text( ax(1),ProgrammedFirstTrialInBlock(1),0.9*ones(1,length(ProgrammedFirstTrialInBlock(1))),BlockContingenciesStringA(1),'FontSize',14), [1:2]); % adding condition labels in the top. One line for the (1) first, (2) middle and (3) last
    arrayfun( @(i) text( ax(1),ProgrammedFirstTrialInBlock(2:end-1)+60,0.9*ones(1,length(ProgrammedFirstTrialInBlock(2:end-1))),BlockContingenciesStringA(2:end-1),'FontSize',14), [1:2]);
    arrayfun( @(i) text( ax(1),ProgrammedFirstTrialInBlock(end)+30,0.9*ones(1,length(ProgrammedFirstTrialInBlock(end))),BlockContingenciesStringA(end),'FontSize',14), [1:2]);
end

a = get(gca,'XTickLabel');
b = get(gca,'YTickLabel');
ylabel(ax(1),'PR2','fontsize',12)

     
     arrayfun( @(i) xline( ax(2), BlockChanges(i)+0.5,'--k'), [1:length(BlockChanges)-1] );                                  % Plot PR2 for Block 3 stimulation
p1 = arrayfun( @(i) plot( ax(2), SubBlockxaxis, AllResponseTimeR1_Sess_Saline(end,:),'k*-','LineWidth',3), [1:2] );                                   % Plot mean PR2
p2 = arrayfun( @(i) plot( ax(2), SubBlockxaxis, AllResponseTimeR2_Sess_Saline(end,:),'k-','LineWidth',3), [1:2] );                                   % Plot mean PR2
p3 = arrayfun( @(i) plot( ax(2), SubBlockxaxis, AllResponseTimeR1_Sess_Muscimol(end,:),'*-','Color',[0.9290 0.6940 0.1250],'LineWidth',3), [1:2] );                                   % Plot mean PR2
p4 = arrayfun( @(i) plot( ax(2), SubBlockxaxis, AllResponseTimeR2_Sess_Muscimol(end,:),'-','Color',[0.9290 0.6940 0.1250],'LineWidth',3), [1:2] );                          
    
     arrayfun( @(i) axis( ax(2), [0 600 0 2]), [1:2]);
     arrayfun( @(i) xticks(ax(2), 0:200:800), [1:2]);

if LabelConditions
    arrayfun( @(i) text( ax(2),ProgrammedFirstTrialInBlock(1),1.75*ones(1,length(ProgrammedFirstTrialInBlock(1))),BlockContingenciesString_PunA(1),'FontSize',14), [1:2]); % adding condition labels in the top. One line for the (1) first, (2) middle and (3) last
    arrayfun( @(i) text( ax(2),ProgrammedFirstTrialInBlock(2:end-1)+60,1.75*ones(1,length(ProgrammedFirstTrialInBlock(2:end-1))),BlockContingenciesStringA(2:end-1),'FontSize',14), [1:2]);
    arrayfun( @(i) text( ax(2),ProgrammedFirstTrialInBlock(end)+30,1.75*ones(1,length(ProgrammedFirstTrialInBlock(end))),BlockContingenciesStringA(end),'FontSize',14), [1:2]);
end

a = get(gca,'XTickLabel');
b = get(gca,'YTickLabel');
ylabel(ax(2),'RT','fontsize',12)


legend (ax(2),[p1(1) p2(1) p3(1) p4(1)], 'Saline R1','Saline R2','Muscimol R1','Muscimol R1','Location','southwest','FontSize',14)
xlabel (ax(2),'Trial Nr')
end

%% Helper functions

%% function[AllPR2_Sess,Allcriterions_Sess,Alldprimes_Sess]=compute_blockwise_metrics(Data_allBData,Data_allBDataKDB)

function [AllPR2_Sess,Allcriterions_Sess,Alldprimes_Sess,AllResponseTimeR1_Sess,AllResponseTimeR2_Sess]=compute_blockwise_metrics(Data_allBData,Data_allBDataKDB)
Aborted = isnan(Data_allBData(:,9));
Datamatrix = Data_allBData;
UpallBDataKDB = Data_allBDataKDB(~Aborted,:);
Alldprimes_Sess       = zeros(max(Datamatrix(:,16)),18);
Allcriterions_Sess    = zeros(max(Datamatrix(:,16)),18);
AllPR2_Sess           = zeros(max(Datamatrix(:,16)),18);
AllResponseTimeR1_Sess     = zeros(max(Datamatrix(:,16)),18);
AllResponseTimeR2_Sess     = zeros(max(Datamatrix(:,16)),18);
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
        ResponseTimeR1         =     mean(CleanData(R1trials,8),1);
        ResponseTimeR2         =     mean(CleanData(R2trials,8),1);
        RewardRate             =     Rewards/length(CleanData);
        Format                 =     1;
        ExtremeStimdprime      =     0;
        Categorywisedprime     =     0;
        [dprime,criterion,PR2] = compute_SDT_metrics(Data, Format,ExtremeStimdprime,Categorywisedprime );
        Alldprimes_Sess(iSess,jSubBlock)        = dprime;
        Allcriterions_Sess(iSess,jSubBlock)     = criterion;
        AllPR2_Sess (iSess,jSubBlock)           = PR2;
         AllResponseTimeR1_Sess(iSess, jSubBlock)       = ResponseTimeR1;
         AllResponseTimeR2_Sess(iSess, jSubBlock)       = ResponseTimeR2;

    end

end
end

%% function[dprime,criterion,PR2,Cat1HR,Cat2FAR] = compute_SDT_metrics(Data,Format,ExtremeStimdprime,Categorywisedprime)
function[dprime,criterion,PR2,Cat1HR,Cat2FAR] = compute_SDT_metrics(Data,Format,ExtremeStimdprime,Categorywisedprime)

% Inputs: Data can be provided in allBDataKDB (Format =0) or allBData
% (Format =1) forms. Unless otherwise specified (Categorywisedprime ==1) it defines the category of the
% stimuli assuming that there are 6 stimuli, 1-3 are Cat 1 and 4-6 are Cat 2. Returns d prime and c.
% It returns only one value so you need to feed the single datapoint for
% which you want the SDT metrics
                                                                            % Luis de la Cuesta  09/22
% ExtremeStimdprime: If 1, dprime is calculated only using stim 1 and stim
% 6 (the easiest stimuli). Otherwise, it encompasses the performance in all
% 6 stimuli.
% Categorywisedprime =1. Use column 2 to define what categories trials are
% instead of the Stimuli. This is preferable by default
                                                                            % Luis de la Cuesta  10/23

if Categorywisedprime ==1
    ExtremeStimdprime = 0;
end

if Format ==0

    Data = Data(not(isnan(Data(:,3))),:); %Clean NaN trials in Rats
    Data = Data(~Data(:,3)==0,:);         %Clean NaN trials in Rats. These two do not interphere
    if Categorywisedprime ==1

        Cat1TrialsInd        = find(Data(:,2)==1);
        Cat2TrialsInd        = find(Data(:,2)==2);
    elseif Categorywisedprime ==0
        if ExtremeStimdprime ==0
            Cat1TrialsInd        = find(Data(:,1)==1|Data(:,1)==2|Data(:,1)==3  );
            Cat2TrialsInd        = find(Data(:,1)==4|Data(:,1)==5|Data(:,1)==6  );
        elseif ExtremeStimdprime ==1
            ExtremeStim = [min(Data(:,1)) max(Data(:,1))];
            Cat1TrialsInd        = find(Data(:,1)==ExtremeStim(1) );
            Cat2TrialsInd        = find(Data(:,1)==ExtremeStim(2) );
        end
    end
    Cat1Hits             = length( find (Data(Cat1TrialsInd,2)==Data(Cat1TrialsInd,3) ));
    Cat1FA               = length( find (Data(Cat1TrialsInd,2)~=Data(Cat1TrialsInd,3) ));

    Cat2Hits             = length( find (Data(Cat2TrialsInd,2)==Data(Cat2TrialsInd,3) ));
    Cat2FA               = length( find (Data(Cat2TrialsInd,2)~=Data(Cat2TrialsInd,3) ));
    
    NrR2                  = length( find (Data(:,3)==2 ) );



elseif Format ==1

    %Data = Data(min(Data(:,1)):max(Data(:,1)),:);      % Remove trials after last responded trial
    Data = Data(not(isnan(Data(:,5))),:); % Clean NaN trials

    Cat1TrialsInd        = find(Data(:,3)==1|Data(:,3)==2|Data(:,3)==3  );
    Cat2TrialsInd        = find(Data(:,3)==4|Data(:,3)==5|Data(:,3)==6  );

    Cat1Hits             = length( find (Data(Cat1TrialsInd,5)==1 ));
    Cat1FA               = length( find (Data(Cat1TrialsInd,5)==2 ));

    Cat2Hits             = length( find (Data(Cat2TrialsInd,5)==2 ));
    Cat2FA               = length( find (Data(Cat2TrialsInd,5)==1 ));

    NrR2                  = length( find (Data(:,5)==2 ) );

    if ExtremeStimdprime
        Cat1TrialsInd        = find(Data(:,3)==1 );
        Cat2TrialsInd        = find(Data(:,3)==6 );

        Cat1Hits             = length( find (Data(Cat1TrialsInd,5)==1 ));
        Cat1FA               = length( find (Data(Cat1TrialsInd,5)==2 ));

        Cat2Hits             = length( find (Data(Cat2TrialsInd,5)==2 ));
        Cat2FA               = length( find (Data(Cat2TrialsInd,5)==1 ));
    end


end


Cat1HR               = Cat1Hits/length(Cat1TrialsInd);
Cat1FAR              = Cat1FA/length(Cat1TrialsInd);

Cat2HR               = Cat2Hits/length(Cat2TrialsInd);
Cat2FAR              = Cat2FA/length(Cat2TrialsInd);

PR2                  = NrR2 / length (Data);

%Correct for extreme values (when there are 0 false alarms or 0 hits).
% Instead use 1/2N. Half a trial to avoid inifity values. Read more at:

% Brown and White 2005.
% Behaviour Research methods


if Cat1Hits == 0
    Cat1HR  = 0.5 *(1/length(Cat1TrialsInd));
    Cat1FAR = 1- 0.5 *(1/length(Cat1TrialsInd));

elseif Cat1FA == 0
    Cat1HR = 1- 0.5 *(1/length(Cat1TrialsInd));
    Cat1FAR = 0.5 *(1/length(Cat1TrialsInd));
end

if Cat2Hits == 0
    Cat2HR = 0.5 *(1/length(Cat2TrialsInd));
    Cat2FAR = 1- 0.5 *(1/length(Cat2TrialsInd));

elseif Cat2FA == 0
    Cat2HR = 1- 0.5 *(1/length(Cat2TrialsInd));
    Cat2FAR = 0.5 *(1/length(Cat2TrialsInd));
end

dprime               = norminv(Cat1HR)-norminv(Cat2FAR);
criterion            = 0.5*(norminv(Cat1HR)+ norminv(Cat2FAR));


end
