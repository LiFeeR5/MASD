// --- NEW LIST PROCESSING LOGIC ---

// 1. Receive the list of services. Peel off the first [Service], keep the [Rest]
+!handle_incident(BaseID, [Service | Rest], Level) 
   <- .concat(BaseID, "_", Service, TaskID);
      !process_service(BaseID, TaskID, Service, Level);
      
      // DISPATCHER DELAY: Wait half a second before asking for the next service
      // This prevents the Regional Agent from accidentally taking all 3 jobs!
      .wait(500); 
      
      !handle_incident(BaseID, Rest, Level).

// Base Case: When the list is empty, stop looping.
+!handle_incident(BaseID, [], Level) <- true.


// --- ACTUAL PROCESSING LOGIC ---

// 1a. Handle LOCAL emergencies
+!process_service(BaseID, TaskID, ReqService, local) 
   <- +current_incident(BaseID, TaskID, ReqService, local); 
      .abolish(received_proposal(TaskID, _, _));
      .abolish(proposal(TaskID, _)); 
      .print("Received LOCAL task: ", TaskID);
      !call_for_proposals(TaskID, ReqService).

// 1b. Handle REGIONAL emergencies
+!process_service(BaseID, TaskID, ReqService, regional) 
   <- +current_incident(BaseID, TaskID, ReqService, regional); 
      .print("Received REGIONAL task: ", TaskID, ". Bypassing local units.");
      .send(escalation_agent, achieve, request_responders(BaseID, TaskID, ReqService, regional, regional_tier)).

// 1c. Handle NATIONAL emergencies
+!process_service(BaseID, TaskID, ReqService, national) 
   <- +current_incident(BaseID, TaskID, ReqService, national); 
      .print("Received NATIONAL task: ", TaskID, ". Bypassing local & regional units.");
      .send(escalation_agent, achieve, request_responders(BaseID, TaskID, ReqService, national, national_tier)).

// 2. Broadcast the request to local services
+!call_for_proposals(TaskID, ReqService)
   <- .print("Phase 1: Requesting proposals from local services for ", TaskID, "...");
      .send([local_police, local_ambulance, local_fire], achieve, propose(TaskID, ReqService));
      .wait(2000); 
      !evaluate_and_assign(TaskID).

// 3. Save incoming proposals
+proposal(TaskID, ETA)[source(Sender)]
   <- .print("Received a proposal from ", Sender, " with ETA: ", ETA, " mins.");
      +received_proposal(TaskID, ETA, Sender).

// 4a. Evaluate: If we have a good ETA, assign the units (Pass the Level!)
+!evaluate_and_assign(TaskID) : received_proposal(TaskID, ETA, Sender) & ETA < 999 & current_incident(BaseID, TaskID, ReqService, Level)
   <- .print("--> ", Sender, " is available (ETA ", ETA,"). Sending assign_units!");
      .send(Sender, achieve, assign_incident(TaskID, Level)).

// 4b. Evaluate: If the ETA is 999, ESCALATE (Pass the BaseID!)
+!evaluate_and_assign(TaskID) : received_proposal(TaskID, 999, _) & current_incident(BaseID, TaskID, ReqService, Level)
   <- .print("--> Local units are insufficient! Triggering ESCALATION!");
      .send(escalation_agent, achieve, request_responders(BaseID, TaskID, ReqService, Level, regional_tier)).

// Phase 3: Handling the Replan Request for LOCAL or REGIONAL problems
+!replan_request(BaseID)[source(replanning_agent)] : current_incident(BaseID, TaskID, ReqService, OldLevel) & (OldLevel == local | OldLevel == regional)
   <- .print("ALERT: Received replan request for ", BaseID, "!");
      .print("--> Dispatching NATIONAL reinforcements! Telling original units to hold the line.");
      
      // Tell BOTH lower tiers to hold the line. The smart agents will filter it themselves!
      .send([local_police, local_ambulance, local_fire], achieve, hold_the_line(TaskID));
      .send([regional_police, regional_ambulance, regional_fire], achieve, hold_the_line(TaskID));
      
      -current_incident(BaseID, TaskID, ReqService, OldLevel);
      +current_incident(BaseID, TaskID, ReqService, national);
      .send(escalation_agent, achieve, request_responders(BaseID, TaskID, ReqService, national, national_tier)).

// Phase 3: Handling the Replan Request for NATIONAL problems
+!replan_request(BaseID)[source(replanning_agent)] : current_incident(BaseID, TaskID, ReqService, national)
   <- .print("ALERT: Received update for ", BaseID, ". The Military has already been notified and will handle it!").