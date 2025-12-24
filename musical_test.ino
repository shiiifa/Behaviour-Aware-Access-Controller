#include <LiquidCrystal.h>
#include <Servo.h>
#include <SPI.h>       // New: For RFID
#include <MFRC522.h>   // New: For RFID

// --- HARDWARE PINS ---
const int PIN_GREEN  = A0;
const int PIN_YELLOW = A1;
const int PIN_RED    = A2;
// PIN_BUTTON removed because Pin 10 is needed for RFID!
const int PIN_SERVO  = 9;
const int PIN_BUZZER = 8;

// --- RFID PINS ---
#define RST_PIN  A3   // Reset moved to A3 to save Pin 9 for Servo
#define SS_PIN   10   // SDA/SS must be on Pin 10

// LCD Pins
const int RS = 7, EN = 6, D4 = 5, D5 = 4, D6 = 3, D7 = 2;
LiquidCrystal lcd(RS, EN, D4, D5, D6, D7);

// Objects
Servo doorLock;
MFRC522 mfrc522(SS_PIN, RST_PIN);

// states
enum SystemState {
  IDLE, AUTH_ATTEMPT, AUTHORIZED, MONITORING, 
  ANOMALY_DETECTED, RESTRICTED, LOCKDOWN
};
SystemState currentState = IDLE;

// the memory
String lastUser = "";
unsigned long lastScanTime = 0;
int rapidScanCount = 0;
const int REPEAT_THRESHOLD_MS = 5000; 
const int MAX_RAPID_SCANS = 3;        

// --- TIME TRACKING VARIABLES ---
const unsigned long START_HOUR = 8;
const unsigned long START_MIN = 0;
const unsigned long START_SEC = 0;
long timeSinceLastScan = 0; 

void setup() {
  Serial.begin(9600); // Standard speed for RFID debugging
  SPI.begin();        // Init SPI bus
  mfrc522.PCD_Init(); // Init RFID
  
  // *** FIX FOR CLONE CHIPS ***
  mfrc522.PCD_SetAntennaGain(mfrc522.RxGain_max);

  // Pins
  pinMode(PIN_GREEN, OUTPUT);
  pinMode(PIN_YELLOW, OUTPUT);
  pinMode(PIN_RED, OUTPUT);
  pinMode(PIN_BUZZER, OUTPUT);

  // Servo Setup
  doorLock.attach(PIN_SERVO);
  doorLock.write(0); // locked

  // LCD Setup
  lcd.begin(16, 2); 
  updateDisplay("SYSTEM BOOT...", "Init RFID...");
  delay(1000);
  updateDisplay("SYSTEM READY", "Scan Card...");

  // Startup Sound
  tone(PIN_BUZZER, 1000, 200);
  delay(200);
  tone(PIN_BUZZER, 1000, 200);

  Serial.println("--- SYSTEM COMPLETE ---");
  Serial.println("Actual_Time, Event_Type, User_ID, State, Time_Since_Last(ms), Note");
}

void loop() {
  // serial input (admin)
  if (Serial.available() > 0) {
    String input = Serial.readStringUntil('\n');
    input.trim();
    if (input.length() > 0) handleInput(input);
  }

  // --- RFID INPUT LOGIC (Replaces Button) ---
  // 1. Look for new cards
  if ( ! mfrc522.PICC_IsNewCardPresent()) {
    return;
  }
  // 2. Select one of the cards
  if ( ! mfrc522.PICC_ReadCardSerial()) {
    return;
  }

  // 3. Convert UID to String
  String content= "";
  for (byte i = 0; i < mfrc522.uid.size; i++) {
     content.concat(String(mfrc522.uid.uidByte[i] < 0x10 ? " 0" : " "));
     content.concat(String(mfrc522.uid.uidByte[i], HEX));
  }
  content.toUpperCase();
  String scannedID = content.substring(1); // Remove leading space

  // 4. Send to your logic
  processScan(scannedID);

  // 5. Halt RFID (Stop reading same card instantly)
  mfrc522.PICC_HaltA();
  // ------------------------------------------

  updateLEDs();
}

void updateLEDs() {
  digitalWrite(PIN_GREEN, LOW);
  digitalWrite(PIN_YELLOW, LOW);
  digitalWrite(PIN_RED, LOW);

  switch (currentState) {
    case AUTHORIZED:
    case MONITORING:      digitalWrite(PIN_GREEN, HIGH); break;
    case RESTRICTED:      digitalWrite(PIN_YELLOW, HIGH); break;
    case ANOMALY_DETECTED:
    case LOCKDOWN:        digitalWrite(PIN_RED, HIGH); break;
  }
}

void updateDisplay(String line1, String line2) {
  lcd.clear();
  lcd.setCursor(0, 0); lcd.print(line1);
  lcd.setCursor(0, 1); lcd.print(line2);
}

void handleInput(String input) {
  String command = input;
  String value = "";
   
  int spaceIndex = input.indexOf(' ');
  if (spaceIndex > 0) {
    command = input.substring(0, spaceIndex);
    value = input.substring(spaceIndex + 1);
  }

  if (command == "SCAN") processScan(value);
  else if (command == "LOCK") {
    currentState = LOCKDOWN;
    doorLock.write(0); 
    tone(PIN_BUZZER, 1000); 
    updateDisplay("! LOCKDOWN !", "Admin Override");
    logEvent("EMERGENCY", "ADMIN", "Manual Lockdown Triggered");
  }
  else if (command == "RESET") {
    currentState = IDLE;
    rapidScanCount = 0;
    lastUser = "";
    lastScanTime = 0; 
    doorLock.write(0); 
    noTone(PIN_BUZZER); 
    updateDisplay("SYSTEM RESET", "Wait...");
    delay(1000);
    updateDisplay("SYSTEM READY", "Scan Card...");
    logEvent("ADMIN_OVERRIDE", "ADMIN", "System Reset Performed");
  }
}

void processScan(String userId) {
  unsigned long now = millis();

  if (userId == lastUser && lastScanTime > 0) {
      timeSinceLastScan = now - lastScanTime;
  } else {
      timeSinceLastScan = 0; 
  }

  // checking the lockdown
  if (currentState == LOCKDOWN) {
    updateDisplay("ACCESS DENIED", "System Locked");
    logEvent("SCAN_IGNORED", userId, "System in LOCKDOWN");
    return;
  }
   
  // checking the behaviour
  if (userId == lastUser) {
    if (now - lastScanTime < REPEAT_THRESHOLD_MS) {
      rapidScanCount++;
      
      if (rapidScanCount >= MAX_RAPID_SCANS) {
        currentState = ANOMALY_DETECTED;
        doorLock.write(0); 
        tone(PIN_BUZZER, 1000); // Continuous Siren
        updateDisplay("ANOMALY DETECTED", "Access Blocked");
        logEvent("ANOMALY", userId, "Freq Violation");
        return; 
      } else {
        currentState = RESTRICTED; 
        for(int i=0; i<3; i++) {
            tone(PIN_BUZZER, 1500); delay(100); 
            noTone(PIN_BUZZER); delay(100);
        }
        updateDisplay("WARNING!", "Too Fast");
        logEvent("WARNING", userId, "Restricted Mode");
      }
    } else {
      rapidScanCount = 1;
    }
  } else {
    rapidScanCount = 1;
  }

  lastUser = userId;
  lastScanTime = now;

  // access grant logic
  if (currentState != ANOMALY_DETECTED) {
    
    // door open
    doorLock.write(90); 
    tone(PIN_BUZZER, 1500, 150); 

    if (currentState != RESTRICTED) {
       currentState = AUTHORIZED;
       updateDisplay("ACCESS GRANTED", userId); // Shows ID on screen
       logEvent("ACCESS_GRANTED", userId, "Entry Allowed");
    } else {
       updateDisplay("CAUTION ENTRY", "Restricted Mode");
       logEvent("GRANTED_RESTRICTED", userId, "Caution");
    }
    
    delay(2000); 
    
    // close door
    doorLock.write(0); 
    
    if (currentState == AUTHORIZED) {
       currentState = MONITORING;
       updateDisplay("SYSTEM READY", "Scan Card...");
    }
  }
}

String getRealTime() {
  unsigned long totalSeconds = (millis() / 1000) + (START_HOUR * 3600) + (START_MIN * 60) + START_SEC;
  unsigned long seconds = totalSeconds % 60;
  unsigned long minutes = (totalSeconds / 60) % 60;
  unsigned long hours = (totalSeconds / 3600) % 24;
   
  String timeString = "";
  if (hours < 10) timeString += "0";
  timeString += String(hours) + ":";
  if (minutes < 10) timeString += "0";
  timeString += String(minutes) + ":";
  if (seconds < 10) timeString += "0";
  timeString += String(seconds);
   
  return timeString;
}

void logEvent(String eventType, String userId, String note) {
  Serial.print("["); Serial.print(getRealTime()); Serial.print("], ");
  Serial.print(eventType); Serial.print(", ");
  Serial.print(userId); Serial.print(", ");
  Serial.print(getStateName(currentState)); Serial.print(", ");
  
  if (timeSinceLastScan > 0) {
     Serial.print("+"); Serial.print(timeSinceLastScan); Serial.print("ms, ");
  } else {
     Serial.print("-, ");
  }
   
  Serial.println(note);
}

String getStateName(SystemState s) {
  switch(s) {
    case IDLE: return "IDLE";
    case AUTH_ATTEMPT: return "AUTH_ATTEMPT";
    case AUTHORIZED: return "AUTHORIZED";
    case MONITORING: return "MONITORING";
    case ANOMALY_DETECTED: return "ANOMALY_DETECTED";
    case RESTRICTED: return "RESTRICTED";
    case LOCKDOWN: return "LOCKDOWN";
    default: return "UNKNOWN";
  }
}
