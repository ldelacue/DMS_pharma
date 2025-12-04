%% Compare_performance_pharma_LME
% Compares averaged behavioral metrics (/PR2/, dprime, reaction and
% response times) over biased blocks only (blocks 2/3, i.e., C1/C2 better) in sessions in
% which Muscimol vs Saline has been infused, by fitting Linear Mixed effect
% models. Pharma is the fixed effect variable and Rat ID, the random effects variable.
                                        % Luis de la Cuesta 12-2025
clear all 
Manipulation = 'Bilateral';
Histology    = 'Both';
load('RP_Pharma_Struct.mat')
Condition    = RP_Pharma_Struct;

%Select subjects to loop over
cond1 = strcmp({Condition.BiasOrder}, 'A');
cond2 = strcmp({Condition.Material}, 'Muscimol');
cond3 = strcmp({Condition.Histology}, Histology);
cond4 = strcmp({Condition.Infusion}, Manipulation);
idx = cond1 & cond2 & cond3 & cond4;
SubjectRow = Condition(idx);

All_AbsBias_vec     = [];
All_Pharma_vec      = [];
All_Rat_vec         = [];
All_React_vec       = [];
All_Resp_vec        = [];
All_dprimes_vec     = [];

for iSubj=1:length(SubjectRow)

% Now lets compute some blockwise metrics of each session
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

        %% Now lets compute some stimulus-wise Pr2 for each block of interest (baseline, biasR1, bias R2, n = 90 trials)
    for iExp = 1:length(Experiments)
        switch Experiments{iExp}
            case 'Saline A'
                Data_allBData = Saline_A_allBData;
                BiasOrder     = {'A'};
                [All_dprimes_bias_R1_Saline_A,All_dprimes_bias_R2_Saline_A,All_pR2_bias_R1_Saline_A,All_pR2_bias_R2_Saline_A,...
                 All_ResponseTimes_R1_Saline_A, All_ResponseTimes_R2_Saline_A,...
                 All_ReactionTimes_R1_Saline_A, All_ReactionTimes_R2_Saline_A] = Compute_Blockwise_Metrics(Data_allBData,BiasOrder,iSubj);
            case 'Saline B'
                Data_allBData = Saline_B_allBData;
                BiasOrder     = {'B'};
                [All_dprimes_bias_R1_Saline_B,All_dprimes_bias_R2_Saline_B,All_pR2_bias_R1_Saline_B,All_pR2_bias_R2_Saline_B,...
                 All_ResponseTimes_R1_Saline_B, All_ResponseTimes_R2_Saline_B,...
                 All_ReactionTimes_R1_Saline_B, All_ReactionTimes_R2_Saline_B] = Compute_Blockwise_Metrics(Data_allBData,BiasOrder,iSubj);
            case 'Muscimol A'
                Data_allBData = Muscimol_A_allBData;
                BiasOrder     = {'A'};
                [All_dprimes_bias_R1_Muscimol_A,All_dprimes_bias_R2_Muscimol_A,All_pR2_bias_R1_Muscimol_A,All_pR2_bias_R2_Muscimol_A,...
                 All_ResponseTimes_R1_Muscimol_A, All_ResponseTimes_R2_Muscimol_A,...
                 All_ReactionTimes_R1_Muscimol_A, All_ReactionTimes_R2_Muscimol_A] = Compute_Blockwise_Metrics(Data_allBData,BiasOrder,iSubj);
            case 'Muscimol B'
                Data_allBData = Muscimol_B_allBData;
                BiasOrder     = {'B'};
                [All_dprimes_bias_R1_Muscimol_B,All_dprimes_bias_R2_Muscimol_B,All_pR2_bias_R1_Muscimol_B,All_pR2_bias_R2_Muscimol_B,...
                 All_ResponseTimes_R1_Muscimol_B, All_ResponseTimes_R2_Muscimol_B,...
                 All_ReactionTimes_R1_Muscimol_B, All_ReactionTimes_R2_Muscimol_B] = Compute_Blockwise_Metrics(Data_allBData,BiasOrder,iSubj);
        end
    end
% Bias in both R1 and R2 blocks. R1 signed-flipped
    AbsBiasVec = [1-All_pR2_bias_R1_Saline_A(:,1); 1-All_pR2_bias_R1_Saline_B(:,1);...
                    All_pR2_bias_R2_Saline_A(:,1); All_pR2_bias_R2_Saline_B(:,1);...
                  1-All_pR2_bias_R1_Muscimol_A(:,1); 1-All_pR2_bias_R1_Muscimol_B(:,1);...
                    All_pR2_bias_R2_Muscimol_A(:,1); All_pR2_bias_R2_Muscimol_B(:,1)];

    RatVec     = [All_pR2_bias_R1_Saline_A(:,2); All_pR2_bias_R1_Saline_B(:,2);...
                  All_pR2_bias_R2_Saline_A(:,2); All_pR2_bias_R2_Saline_B(:,2);...
                  All_pR2_bias_R1_Muscimol_A(:,2); All_pR2_bias_R1_Muscimol_B(:,2);...
                  All_pR2_bias_R2_Muscimol_A(:,2); All_pR2_bias_R2_Muscimol_B(:,2)];

    PharmaVec  = [zeros(size(All_pR2_bias_R1_Saline_A,1),1); zeros(size(All_pR2_bias_R1_Saline_B,1),1);...
                  zeros(size(All_pR2_bias_R2_Saline_A,1),1); zeros(size(All_pR2_bias_R2_Saline_B,1),1);...
                  ones(size(All_pR2_bias_R1_Muscimol_A,1),1); ones(size(All_pR2_bias_R1_Muscimol_B,1),1);...
                  ones(size(All_pR2_bias_R2_Muscimol_A,1),1); ones(size(All_pR2_bias_R2_Muscimol_B,1),1)];


    RespTimeVec  = [All_ResponseTimes_R1_Saline_A; All_ResponseTimes_R1_Saline_B;...
                    All_ResponseTimes_R2_Saline_A; All_ResponseTimes_R2_Saline_B;...
                    All_ResponseTimes_R1_Muscimol_A; All_ResponseTimes_R1_Muscimol_B;...
                    All_ResponseTimes_R2_Muscimol_A; All_ResponseTimes_R2_Muscimol_B;];
    ReactTimeVec = [All_ReactionTimes_R1_Saline_A; All_ReactionTimes_R1_Saline_B;...
                    All_ReactionTimes_R2_Saline_A; All_ReactionTimes_R2_Saline_B;...
                    All_ReactionTimes_R1_Muscimol_A; All_ReactionTimes_R1_Muscimol_B;...
                    All_ReactionTimes_R2_Muscimol_A; All_ReactionTimes_R2_Muscimol_B;];

   DprimeVec = [All_dprimes_bias_R1_Saline_A(:,1); All_dprimes_bias_R1_Saline_B(:,1);...
                All_dprimes_bias_R2_Saline_A(:,1); All_dprimes_bias_R2_Saline_B(:,1);...
                All_dprimes_bias_R1_Muscimol_A(:,1); All_dprimes_bias_R1_Muscimol_B(:,1);...
                All_dprimes_bias_R2_Muscimol_A(:,1); All_dprimes_bias_R2_Muscimol_B(:,1)];

All_AbsBias_vec     = [All_AbsBias_vec;AbsBiasVec];
All_Pharma_vec      = [All_Pharma_vec; PharmaVec ];
All_Rat_vec         = [All_Rat_vec;RatVec];
All_React_vec       = [All_React_vec;ReactTimeVec];
All_Resp_vec        = [All_Resp_vec;RespTimeVec];
All_dprimes_vec     = [All_dprimes_vec;DprimeVec];

clearvars AbsBiasVec RatVec PharmaVec ReactTimeVec RespTimeVec DprimeVec
end

% Generate Table
VariableNames= {'AbsoluteBias','Pharma','rat', 'ReactionTimes', 'ResponseTimes','dprime'};
tbl = table( All_AbsBias_vec, All_Pharma_vec, categorical(All_Rat_vec),All_React_vec,All_Resp_vec,All_dprimes_vec, 'VariableNames',VariableNames);
%% Test hypothesis 
% 1) pR2 affected by pharma?
% Fit Model
lme1 = fitlme(tbl,'AbsoluteBias ~ 1 + Pharma + (1|rat)')
% Plot results
PR2    = table2array(tbl(:,1));
pharma  = table2array(tbl(:,2));
ratID   = double(table2array(tbl(:,3)));
nrats   = numel(unique(ratID));
figure
subplot(1,4,1)
colors = lines(nrats);
boxplot(PR2,pharma); hold on
for i = 1:nrats,for j = 1:2
  plot(j+0.3+rand*0.1,PR2(ratID==i & pharma==j-1),'.','Color',colors(i,:))
end,end
axis([.5,2.5,0,1]),ylabel('P(R2)')
set(gca,'XTick',1:2,'XTickLabel',{'Saline','Musc'})

% 2) dprime affected by pharma?
% Fit Model
lme1 = fitlme(tbl,'dprime ~ 1 + Pharma + (1|rat)')
% Plot results
dprime    = table2array(tbl(:,6));
pharma  = table2array(tbl(:,2));
ratID   = double(table2array(tbl(:,3)));
nrats   = numel(unique(ratID));
subplot(1,4,2)
colors = lines(nrats);
boxplot(dprime,pharma); hold on
for i = 1:nrats,for j = 1:2
  plot(j+0.3+rand*0.1,dprime(ratID==i & pharma==j-1),'.','Color',colors(i,:))
end,end
axis([.5,2.5,0,4]),ylabel('dprime')
set(gca,'XTick',1:2,'XTickLabel',{'Saline','Musc'})

% 3) Reaction Times affected by pharma?
% Fit Model
lme3 = fitlme(tbl,'ReactionTimes ~ 1 + Pharma + (1|rat)')
% Plot results
ReactionTimes    = table2array(tbl(:,4));
pharma  = table2array(tbl(:,2));
ratID   = double(table2array(tbl(:,3)));
nrats   = numel(unique(ratID));
subplot(1,4,3)
colors = lines(nrats);
boxplot(ReactionTimes,pharma); hold on
for i = 1:nrats,for j = 1:2
  plot(j+0.3+rand*0.1,ReactionTimes(ratID==i & pharma==j-1),'.','Color',colors(i,:))
end,end
axis([.5,2.5,0,0.2]),ylabel('Reaction Times')
set(gca,'XTick',1:2,'XTickLabel',{'Saline','Musc'})

% 4) Response Times affected by pharma?
lme4 = fitlme(tbl,'ResponseTimes ~ 1 + Pharma + (1|rat)')
% Plot results
ResponseTimes    = table2array(tbl(:,5));
pharma  = table2array(tbl(:,2));
ratID   = double(table2array(tbl(:,3)));
nrats   = numel(unique(ratID));
subplot(1,4,4)
colors = lines(nrats);
boxplot(ResponseTimes,pharma); hold on
for i = 1:nrats,for j = 1:2
  plot(j+0.3+rand*0.1,ResponseTimes(ratID==i & pharma==j-1),'.','Color',colors(i,:))
end,end
axis([.5,2.5,0,1.4]),ylabel('Response Times')
set(gca,'XTick',1:2,'XTickLabel',{'Saline','Musc'})

%% Helper functions
%%  function [...] = Compute_Blockwise_Metrics(Data_allBData,BiasOrder,iSubj)

function [All_dprimes_bias_R1,All_dprimes_bias_R2,All_pR2_bias_R1,All_pR2_bias_R2,...
    All_ResponseTimes_bias_R1,All_ResponseTimes_bias_R2,...
    All_ReactionTimes_bias_R1,All_ReactionTimes_bias_R2] = Compute_Blockwise_Metrics(Data_allBData,BiasOrder,iSubj)
    contingencies = {'R1 better','R2 better'} ;
    Aborted       = isnan(Data_allBData(:,5));
    Datamatrix    = Data_allBData;

    for iSess = 1:max(Datamatrix(:,16)) % for all sessions
        ThisSessionTrials = find(Datamatrix(:,16)==iSess);
        N = size(ThisSessionTrials,1);  % number of rows in your data
        idx = ceil((1:N)'/30);          % create the grouping column (as a column vector)
        Datamatrix(ThisSessionTrials,17)=idx;  
    end
    clearvars ThisSessionTrials
    UpDatamatrix = Datamatrix(~Aborted,:);
    for iSess = 1:max(UpDatamatrix(:,16))
        for jSubBlock = 1:max(UpDatamatrix(UpDatamatrix(:,16)==iSess,17)) % for all subblocks in this session
            Data   = UpDatamatrix(UpDatamatrix(:,17) == jSubBlock & UpDatamatrix(:,16)==iSess,:);
            Format                 =     1;
            ExtremeStimdprime      =     1;
            Categorywisedprime     =     0;
            [dprime,criterion,PR2] = compute_SDT_metrics(Data, Format,ExtremeStimdprime,Categorywisedprime );
            ResponseTime         =     mean(Data(:,8),1);
            ReactionTime         =     mean(Data(:,7)-Data(:,4)-Data(:,8),1);
            Alldprimes_Sess(iSess,jSubBlock)        = dprime;
            Allcriterions_Sess(iSess,jSubBlock)     = criterion;
            AllPR2_Sess (iSess,jSubBlock)           = PR2;
            AllResponseTimes(iSess,jSubBlock)   = ResponseTime;
            AllReactionTimes(iSess,jSubBlock)   = ReactionTime;
        end
    end
        for iCont = 1:length(contingencies)
            switch contingencies{iCont}
           
                case 'R1 better'
                    if strcmp (BiasOrder,'A')
                        SubBlockOfInterest        = [7,8,9];
                    elseif strcmp(BiasOrder,'B')
                        SubBlockOfInterest        = [12,13,14];
                    end       
                    All_dprimes_bias_R1 = mean(Alldprimes_Sess(:,SubBlockOfInterest),2);
                    All_pR2_bias_R1(:,1) = mean(AllPR2_Sess(:,SubBlockOfInterest),2);
                    All_pR2_bias_R1(:,2) = iSubj;
                    All_ResponseTimes_bias_R1    = mean(AllResponseTimes(:,SubBlockOfInterest),2);
                    All_ReactionTimes_bias_R1    = mean(AllReactionTimes(:,SubBlockOfInterest),2);


                case 'R2 better'
                    if strcmp (BiasOrder,'A')
                        SubBlockOfInterest        = [12,13,14];
                    elseif strcmp(BiasOrder,'B')
                        SubBlockOfInterest        = [7,8,9];
                    end
                    All_dprimes_bias_R2 = mean(Alldprimes_Sess(:,SubBlockOfInterest),2);
                    All_pR2_bias_R2(:,1) = mean(AllPR2_Sess(:,SubBlockOfInterest),2);
                    All_pR2_bias_R2(:,2) = iSubj;
                    All_ResponseTimes_bias_R2    = mean(AllResponseTimes(:,SubBlockOfInterest),2);
                    All_ReactionTimes_bias_R2    = mean(AllReactionTimes(:,SubBlockOfInterest),2);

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
