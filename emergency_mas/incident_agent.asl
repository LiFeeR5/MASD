// Listen for the Triage Agent to order monitoring (This replaces active_incident)
+!start_monitoring(ID)[source(triage_agent)]
   <- .print("Incident Agent is now monitoring real-time data for: ", ID);
      !monitor_incident(ID).

+!monitor_incident(ID)
   <- // Wait 6 seconds to simulate the situation worsening over time
      .wait(6000); 
      
      // We will only simulate the wind picking up for fire emergencies to be realistic!
      if ( .substring("fire", ID) ) {
          .print("CRITICAL UPDATE: The wind just picked up! Incident ", ID, " is spreading rapidly!");
          .send(replanning_agent, tell, incident_update(ID, "severity_increased"));
      } else {
          .print("Update: Incident ", ID, " is stable. No replanning needed.");
      }.