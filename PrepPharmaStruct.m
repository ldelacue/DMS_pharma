
StimulusValues1 = [5117.7, 5954.5, 6670.8, 7195.5, 8061.1, 9379.2 ];
StimulusValues2 = [3780.3, 4744.5, 5520.3, 8695.2, 10117,  12697  ];
StimulusValues3 = [4744.5, 5520.3, 6422.9, 7473.2, 8695.2, 10117 ];

%% Get Directories

% RP manipulations
addpath 'V:\luis\behaviour\Tabea\TD01\RP\Bilateral\Muscimol'
addpath 'V:\luis\behaviour\Tabea\TD01\RP\Bilateral\Saline'
addpath 'V:\luis\behaviour\Tabea\TD01\RP\Unilateral left\Muscimol'
addpath 'V:\luis\behaviour\Tabea\TD01\RP\Unilateral left\Saline'
addpath 'V:\luis\behaviour\Tabea\TD01\RP\Unilateral right\Muscimol'
addpath 'V:\luis\behaviour\Tabea\TD01\RP\Unilateral right\Saline'

addpath 'V:\luis\behaviour\Tabea\TD02\RP'
addpath 'V:\luis\behaviour\Tabea\TD02\RP\Unilateral left'
addpath 'V:\luis\behaviour\Tabea\TD02\RP\Unilateral right'

addpath 'V:\luis\behaviour\Tabea\TD03\RP'
addpath 'V:\luis\behaviour\Tabea\TD03\RP\Unilateral left'
addpath 'V:\luis\behaviour\Tabea\TD03\RP\Unilateral right'

addpath 'V:\luis\behaviour\Tabea\TD04\RP'
addpath 'V:\luis\behaviour\Tabea\TD04\RP\Unilateral left'
addpath 'V:\luis\behaviour\Tabea\TD04\RP\Unilateral right'

addpath 'V:\luis\behaviour\Tabea\TD05\RP'
addpath 'V:\luis\behaviour\Tabea\TD05\RP\Unilateral left'
addpath 'V:\luis\behaviour\Tabea\TD05\RP\Unilateral right'

addpath 'V:\luis\behaviour\Tabea\TD06\RP'
addpath 'V:\luis\behaviour\Tabea\TD06\RP\Unilateral left'
addpath 'V:\luis\behaviour\Tabea\TD06\RP\Unilateral right'

addpath 'V:\luis\behaviour\Tabea\TD07\RP'
addpath 'V:\luis\behaviour\Tabea\TD07\RP\Unilateral left'
addpath 'V:\luis\behaviour\Tabea\TD07\RP\Unilateral right'

%Punishment
addpath 'V:\luis\behaviour\Tabea\TD01\Punishment\Saline'
addpath 'V:\luis\behaviour\Tabea\TD01\Punishment\Muscimol'
addpath 'V:\luis\behaviour\Tabea\TD02\Punishment\Saline'
addpath 'V:\luis\behaviour\Tabea\TD02\Punishment\Muscimol'
addpath 'V:\luis\behaviour\Tabea\TD03\Punishment\Saline'
addpath 'V:\luis\behaviour\Tabea\TD03\Punishment\Muscimol'
addpath 'V:\luis\behaviour\Tabea\TD05\Punishment\Saline'
addpath 'V:\luis\behaviour\Tabea\TD05\Punishment\Muscimol'
addpath 'V:\luis\behaviour\Tabea\TD06\Punishment\Saline'
addpath 'V:\luis\behaviour\Tabea\TD06\Punishment\Muscimol'
addpath 'V:\luis\behaviour\Tabea\TD07\Punishment\Saline'
addpath 'V:\luis\behaviour\Tabea\TD07\Punishment\Muscimol'

%% Select the Dataset to load
topLevelFolder  = fullfile('V:\luis\behaviour\Tabea\TD07\Punishment\Saline');
StimulusValues  = [5954.5, 6670.8, 6798.2, 7060.6, 7195.5, 8061.1];%StimulusValues3;%
RatID           = 'TD07';
Material        = 'Saline';
Infusion        = 'Bilateral'; %Bilateral, Right H, Left H
Histology       = 'Both'; %which cannulae placement have been histologically confirmed?. Both, Left, Right
DatasetNr       =  12;
BiasOrder       = 'A';
[numberOfFilesxFolder,~,fullFileName] = getSessions (topLevelFolder);    % Define a starting folder and get mat files
UpallBData      = [];
UpallBDataKDB   = [];

for iSess=1:length(fullFileName) %loop over the sessions
   
        %[allBData,allBDataKDB]  = mBMatrix5(fullFileName{1,iSess},0,0);
        [allBData,allBDataKDB]  = mCDMat(fullFileName{1,iSess},0);
        allBData(:,16)   = iSess;
        allBDataKDB(:,6) = iSess;
        allBDataKDB      = allBDataKDB(:,1:6);

        UpallBData = vertcat (UpallBData,allBData);
        UpallBDataKDB = vertcat (UpallBDataKDB,allBDataKDB);

end

%UpallBData = UpallBData (not(isnan(UpallBData(:,5))),:); % Get rid of withdrawals

% Make struct

        field1  = 'animalID'               ;  value1  = RatID;                    % changes from rat to rat
        field2  = 'Material'               ;  value2  = Material;                     % changes from rat to rat (maybe)
        field3  = 'Infusion'               ;  value3  = Infusion;                       % does not change
        field4  = 'Histology'              ;  value4  = Histology;                       % does not change
        field5  = 'allBData'               ;  value5  = UpallBData;                % changes from recording to recording
        field6  = 'allBDataKDB'            ;  value6  = UpallBDataKDB;                % changes from recording to recording
        field7  = 'StimSequence_Hz'        ;  value7  = StimulusValues;       
        field8  = 'BiasOrder'              ;  value8  = BiasOrder;
        field9  = 'Comments'               ;  value9  = [''];

      PUN_Pharma_Struct(DatasetNr) = struct(field1,value1,field2,value2,field3,value3,...
            field4,value4,field5,value5,field6,value6,field7,value7,field8,value8,field9,value9);