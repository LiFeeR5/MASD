// --- 1. Define the Database of Scenarios ---
scenario(1, "fire", ["fire_truck"], local).
scenario(2, "crash", ["ambulance", "police"], local).
scenario(3, "robbery", ["police"], local).
scenario(4, "highway_pileup", ["ambulance", "police", "fire_truck"], regional).
scenario(5, "wildfire", ["fire_truck"], national).

// --- Our Global ID Counter ---
incident_counter(1).

// --- 2. Start the Engine ---
!start_monitoring.

+!start_monitoring
   <- .print("Triage Agent online. Monitoring for incoming calls...");
      !generate_random_call.

// --- 3. The Infinite Loop ---
+!generate_random_call
   <- // Wait between 15 and 25 seconds
      .random(WaitFactor);
      WaitTime = math.round((WaitFactor * 6000) + 4000); 
      .wait(WaitTime);

      // Roll a dice between 1 and 5
      .random(ScenarioFactor);
      DiceRoll = math.round((ScenarioFactor * 4) + 1);
      ?scenario(DiceRoll, BaseName, ReqServices, Level);

      // Get the current counter, create the Unique ID, and add 1
      ?incident_counter(Count);
      .concat(BaseName, "_", Count, UniqueID);
      -+incident_counter(Count + 1);

      .print("--------------------------------------------------");
      .print("RING RING! New Call: ", UniqueID, " | Needs: ", ReqServices, " | Level: ", Level);

      // Tell the Coordinator and Incident agent to ACHIEVE this new goal
      .send(coordinator, achieve, handle_incident(UniqueID, ReqServices, Level));
      .send(incident_agent, achieve, start_monitoring(UniqueID));

      !generate_random_call.