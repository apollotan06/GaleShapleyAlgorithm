%Gale Shapley Algo: Consider case where Rider(P2)->Driver(P1)
%Step 1: Find first preference of each Rider
%Each Rider has to propose to their first choice
%At the end of each round, if every driver only has 1 proposal, then end
%Else, if there is at least one driver with multiple proposals, then we
%will have to evaluate which proposal the driver likes more and kick the
%loser out. The new round will be the rejected riders proposing and then
%algorithm will continue until every driver has same amount of proposals. 

%Create a list of all the Riders and their current drivers that they want
%to propose to that round. If there is a driver that appears more than
%once, go to the drivers and evaluate which rider is highest on
%preferences. 


%Q1
P1 = [3 3 2 3; 4 1 3 2; 2 4 4 1; 1 2 1 4];
P2 = [1 2 3 4; 1 4 3 2; 2 1 3 4; 4 2 3 1];

function [Match, NumStages] = GaleShapleyAlgorith(P1,P2)
    %RiderPrefs will make it easier so that we can just add +1 to index to
    %get the next person that they would propose to. 
    [~, RiderPrefs] = sort(P2, 2, "ascend");
    [m,n] = size(P1);
    Match = zeros(m, n);
    %tempMatches: Index = Driver ID, Value = Rider ID
    tempMatches = zeros(m,1);
    
    %Every Rider, will update entire array with currently matched riders
    %and use the riders in the list to advance the position of
    %RiderPreferencePositions
    unmatchedRiders = 1:m;
    for i = 1:m
        unmatchedRiders(i) = i;
    end

    riderPreferencePositions = ones(m,1);
    NumStages = 0;
    while true
        % use for loop to find riders that are missing form the tempMatches
        % list
                
        if isempty(unmatchedRiders)
            break;
        end


         %current rider number
            r = unmatchedRiders(1);
            %need to take out of the list to get to next one
            unmatchedRiders(1) = [];
            %Gets the preference position that that rider is on
            pick = riderPreferencePositions(r);
            %Gets the driver that rider r will pick 
            targetDriver = RiderPrefs(r, pick);
            %Propose to that position on the RiderPrefs list
            if (tempMatches(targetDriver)==0)
                tempMatches(targetDriver) = r;
            
            else 
                %We want to get the rider that is originally matched and
                %compare that to the current rider
                %
                % Below works because there should be already a match to the
                %driver that we are trying to replace
                currentRider = tempMatches(targetDriver);
                rankOld = P1(targetDriver, currentRider);
                rankNew = P1(targetDriver, r);

                if rankNew<rankOld
                    tempMatches(targetDriver) = r;
                    unmatchedRiders(end+1) = currentRider;
                    riderPreferencePositions(currentRider) = riderPreferencePositions(currentRider)+1;
                else
                    unmatchedRiders(end+1) = r;
                    riderPreferencePositions(r) = riderPreferencePositions(r)+1;
                end
            end
            NumStages = NumStages+1;
           
    end
    for driverID = 1:n
        riderID = tempMatches(driverID);
        if riderID > 0
            Match(riderID, driverID) = 1;
        end
    end           
end

        




