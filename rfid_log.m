% =========================================================================
%  RFID LOG ANALYZER (Separate Figures)
% =========================================================================

% --- 1. RAW DATA INPUT ---
logLines = [ ...
    "--- SYSTEM COMPLETE ---";
    "Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note";
    "[08:00:11], ACCESS_GRANTED, E4 9D C2 01, AUTHORIZED, -, Entry Allowed";
    "[08:00:23], ACCESS_GRANTED, E4 9D C2 01, AUTHORIZED, +12169ms, Entry Allowed";
    "[08:00:28], WARNING, E4 9D C2 01, RESTRICTED, +4222ms, Restricted Mode";
    "[08:00:28], GRANTED_RESTRICTED, E4 9D C2 01, RESTRICTED, +4222ms, Caution";
    "[08:00:33], ANOMALY, E4 9D C2 01, ANOMALY_DETECTED, +4852ms, Freq Violation";
    "[08:00:59], ADMIN_OVERRIDE, ADMIN, IDLE, +4852ms, System Reset Performed";
    "--- SYSTEM COMPLETE ---";
    "Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note";
    "[08:00:07], ACCESS_GRANTED, E4 9D C2 01, AUTHORIZED, -, Entry Allowed";
    "[08:00:14], ACCESS_GRANTED, E4 9D C2 01, AUTHORIZED, +6962ms, Entry Allowed";
    "[08:00:19], WARNING, E4 9D C2 01, RESTRICTED, +4307ms, Restricted Mode";
    "[08:00:19], GRANTED_RESTRICTED, E4 9D C2 01, RESTRICTED, +4307ms, Caution";
    "--- SYSTEM COMPLETE ---";
    "Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note";
    "[08:00:08], ACCESS_GRANTED, E4 9D C2 01, AUTHORIZED, -, Entry Allowed";
    "[08:00:20], ACCESS_GRANTED, E4 9D C2 01, AUTHORIZED, +11579ms, Entry Allowed";
    "[08:00:24], WARNING, E4 9D C2 01, RESTRICTED, +3828ms, Restricted Mode";
    "[08:00:24], GRANTED_RESTRICTED, E4 9D C2 01, RESTRICTED, +3828ms, Caution";
    "[08:00:35], GRANTED_RESTRICTED, E4 9D C2 01, RESTRICTED, +11421ms, Caution";
    "[08:00:38], WARNING, E4 9D C2 01, RESTRICTED, +2071ms, Restricted Mode";
    "[08:00:38], GRANTED_RESTRICTED, E4 9D C2 01, RESTRICTED, +2071ms, Caution";
    "[08:00:40], ANOMALY, E4 9D C2 01, ANOMALY_DETECTED, +2707ms, Freq Violation";
    "[08:01:08], ADMIN_OVERRIDE, ADMIN, IDLE, +2707ms, System Reset Performed";
    "--- SYSTEM COMPLETE ---";
    "Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note";
    "[08:00:05], ACCESS_GRANTED, 25 2C B4 02, AUTHORIZED, -, Entry Allowed";
    "[08:00:14], ACCESS_GRANTED, 25 2C B4 02, AUTHORIZED, +9570ms, Entry Allowed";
    "[08:00:20], ACCESS_GRANTED, 25 2C B4 02, AUTHORIZED, +5709ms, Entry Allowed";
    "[08:00:26], ACCESS_GRANTED, 25 2C B4 02, AUTHORIZED, +5606ms, Entry Allowed";
    "[08:00:30], WARNING, 25 2C B4 02, RESTRICTED, +3626ms, Restricted Mode";
    "[08:00:30], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +3626ms, Caution";
    "[08:00:35], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +5690ms, Caution";
    "[08:00:39], WARNING, 25 2C B4 02, RESTRICTED, +4044ms, Restricted Mode";
    "[08:00:40], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +4044ms, Caution";
    "[08:00:43], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +4032ms, Freq Violation";
    "[08:01:00], ADMIN_OVERRIDE, ADMIN, IDLE, +4032ms, System Reset Performed";
    "--- SYSTEM COMPLETE ---";
    "Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note";
    "[08:00:05], ACCESS_GRANTED, 25 2C B4 02, AUTHORIZED, -, Entry Allowed";
    "[08:00:09], WARNING, 25 2C B4 02, RESTRICTED, +2571ms, Restricted Mode";
    "[08:00:09], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +2571ms, Caution";
    "[08:00:11], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +2766ms, Freq Violation";
    "[08:00:31], ADMIN_OVERRIDE, ADMIN, IDLE, +2766ms, System Reset Performed";
    "--- SYSTEM COMPLETE ---";
    "Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note";
    "[08:00:05], ACCESS_GRANTED, 25 2C B4 02, AUTHORIZED, -, Entry Allowed";
    "[08:00:10], WARNING, 25 2C B4 02, RESTRICTED, +4981ms, Restricted Mode";
    "[08:00:10], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +4981ms, Caution";
    "[08:00:16], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +6311ms, Caution";
    "[08:00:20], WARNING, 25 2C B4 02, RESTRICTED, +3340ms, Restricted Mode";
    "[08:00:20], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +3340ms, Caution";
    "[08:00:22], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +2732ms, Freq Violation";
    "[08:00:42], ADMIN_OVERRIDE, ADMIN, IDLE, +2732ms, System Reset Performed";
    "--- SYSTEM COMPLETE ---";
    "Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note";
    "[08:00:07], ACCESS_GRANTED, 25 2C B4 02, AUTHORIZED, -, Entry Allowed";
    "[08:00:11], WARNING, 25 2C B4 02, RESTRICTED, +3647ms, Restricted Mode";
    "[08:00:11], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +3647ms, Caution";
    "[08:00:13], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +2927ms, Freq Violation";
    "[08:00:35], WARNING, 25 2C B4 02, RESTRICTED, +250ms, Restricted Mode";
    "[08:00:35], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +250ms, Caution";
    "[08:00:48], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +13099ms, Caution";
    "[08:00:51], WARNING, 25 2C B4 02, RESTRICTED, +2438ms, Restricted Mode";
    "[08:00:51], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +2438ms, Caution";
    "[08:00:53], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +2740ms, Freq Violation";
    "[08:00:54], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +3667ms, Freq Violation";
    "[08:00:55], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +4568ms, Freq Violation";
    "[08:00:55], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +4787ms, Freq Violation";
    "[08:00:57], WARNING, 25 2C B4 02, RESTRICTED, +652ms, Restricted Mode";
    "[08:00:57], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +652ms, Caution";
    "[08:01:01], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +4726ms, Freq Violation";
    "[08:01:12], WARNING, 25 2C B4 02, RESTRICTED, +806ms, Restricted Mode";
    "[08:01:12], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +806ms, Caution";
    "[08:01:15], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +3892ms, Freq Violation";
    "[08:01:16], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +4496ms, Freq Violation";
    "[08:01:19], WARNING, 25 2C B4 02, RESTRICTED, +46ms, Restricted Mode";
    "[08:01:19], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +46ms, Caution";
    "--- SYSTEM COMPLETE ---";
    "Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note";
    "[08:00:06], ACCESS_GRANTED, 25 2C B4 02, AUTHORIZED, -, Entry Allowed";
    "[08:00:09], WARNING, 25 2C B4 02, RESTRICTED, +2829ms, Restricted Mode";
    "[08:00:09], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +2829ms, Caution";
    "[08:00:11], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +2741ms, Freq Violation";
    "[08:00:17], WARNING, 25 2C B4 02, RESTRICTED, +672ms, Restricted Mode";
    "[08:00:17], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +672ms, Caution";
    "--- SYSTEM COMPLETE ---";
    "Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note";
    "[08:00:05], ACCESS_GRANTED, 25 2C B4 02, AUTHORIZED, -, Entry Allowed";
    "[08:00:09], WARNING, 25 2C B4 02, RESTRICTED, +2802ms, Restricted Mode";
    "[08:00:09], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +2802ms, Caution";
    "[08:00:11], ANOMALY, 25 2C B4 02, ANOMALY_DETECTED, +2978ms, Freq Violation";
    "[08:00:28], WARNING, 25 2C B4 02, RESTRICTED, +2273ms, Restricted Mode";
    "[08:00:28], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +2273ms, Caution";
    "[08:00:36], GRANTED_RESTRICTED, 25 2C B4 02, RESTRICTED, +8967ms, Caution";
    "--- SYSTEM COMPLETE ---";
    "Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note";
    "[08:00:50], ACCESS_GRANTED, 25 2C B4 02, AUTHORIZED, -, Entry Allowed";
];

% --- 2. PARSE THE DATA ---
extractedEvents = [];
extractedUsers = [];
extractedDeltas = [];

for i = 1:length(logLines)
    line = strtrim(logLines(i));
    
    % Skip headers and separators
    if line == "" || startsWith(line, "---") || startsWith(line, "Actual_Time")
        continue;
    end
    
    parts = split(line, ',');
    
    if length(parts) >= 5
        evt = strtrim(parts(2));
        usr = strtrim(parts(3));
        dt  = strtrim(parts(5));
        
        extractedEvents = [extractedEvents; evt];
        extractedUsers  = [extractedUsers; usr];
        extractedDeltas = [extractedDeltas; dt];
    end
end

% --- 3. CLEAN THE DATA ---
cleanDelta = replace(extractedDeltas, ["+", "ms"], "");
cleanDelta = replace(cleanDelta, "-", "0");
numericDeltas = str2double(cleanDelta);

catEvents = categorical(extractedEvents);
catUsers = categorical(extractedUsers);

% --- 4. PLOT 1: ANOMALIES PER USER (Figure 1) ---
figure('Name', 'Security Anomalies', 'NumberTitle', 'off', 'Color', 'w');

isAnomaly = (catEvents == 'ANOMALY');

if any(isAnomaly)
    anomalyUsers = catUsers(isAnomaly);
    h = histogram(anomalyUsers);
    
    title('Security Anomalies per User (Forensics)');
    xlabel('User ID');
    ylabel('Count of Anomalies');
    h.FaceColor = [0.85 0.33 0.1]; % Rust color
else
    title('No Anomalies Detected');
end
grid on;

% --- 5. PLOT 2: TIME BETWEEN SCANS (Figure 2) ---
figure('Name', 'Scan Timing Analysis', 'NumberTitle', 'off', 'Color', 'w');

validScans = numericDeltas > 0;

if any(validScans)
    xIndex = 1:length(numericDeltas);
    
    scatter(xIndex(validScans), numericDeltas(validScans), 60, 'Filled', ...
        'MarkerFaceColor', [0.49 0.18 0.56]); % Purple
    
    hold on;
    yline(5000, '--r', 'Rapid Scan Limit (5s)', 'LineWidth', 2);
    
    title('Time Gap Between Scans (Speed Analysis)');
    xlabel('Scan Sequence Number');
    ylabel('Time Delta (ms)');
    grid on;
    hold off;
else
    title('No Rapid Scans Recorded');
end