waitlist([]).

// --- 1. Receive Requests and Memorize them ---

+!request_responders(BaseID, TaskID, ReqServices, Level, regional_tier)[source(coordinator)]
   <- +active_escalation(BaseID, TaskID, ReqServices, Level);
      .abolish(proposal(TaskID, _)); 
      .print("Phase 2 Activated: Requesting REGIONAL responders for incident ", TaskID);
      .send([regional_police, regional_ambulance, regional_fire], achieve, propose(TaskID, ReqServices)).

+!request_responders(BaseID, TaskID, ReqServices, Level, national_tier)[source(coordinator)]
   <- +active_escalation(BaseID, TaskID, ReqServices, Level);
      .abolish(proposal(TaskID, _)); 
      .print("Phase 3 Escalation: Requesting NATIONAL responders for incident ", TaskID);
      .send(national_service, achieve, propose(TaskID, ReqServices)).

// --- 2. Handle the Proposals ---

// 2a. If the ETA is good (< 999), assign the work
+proposal(TaskID, ETA)[source(Sender)] : ETA < 999 & active_escalation(_, TaskID, _, Level)
   <- .print("Received ESCALATED proposal from ", Sender, " with ETA: ", ETA, " mins.");
      .print("--> Assigning escalated units from ", Sender, " to the incident!");
      .send(Sender, achieve, assign_incident(TaskID, Level)).

// 2b. If REGIONAL is busy (999), automatically push it up to NATIONAL!
+proposal(TaskID, 999)[source(Sender)] : .substring("regional", Sender) & active_escalation(BaseID, TaskID, ReqServices, Level)
   <- .print(Sender, " is BUSY for incident ", TaskID, ". Escalating to NATIONAL level!");
      .send(national_service, achieve, propose(TaskID, ReqServices)).

// 2c. TRUE WAITING LIST: Add to the END of the Jason List!
+proposal(TaskID, 999)[source(national_service)] : active_escalation(BaseID, TaskID, ReqServices, Level)
   <- .print("⏳ QUEUEING: All tiers busy! Adding task ", TaskID, " to the waitlist.");
      ?waitlist(L); // Get the current list
      .concat(L, [task(BaseID, TaskID, ReqServices, Level)], NewList); // Add to the end
      -+waitlist(NewList). // Save the updated list


// --- 3. The Smart Filtered Queue Manager ---

// 1. National Agent frees up: They are a wildcard and can take the absolute oldest task of ANY type!
+!check_queue(Agent, "wildcard") : waitlist([task(BaseID, TaskID, ReqService, Level) | Rest])
   <- .print("🔔 QUEUE ALERT: ", Agent, " (National Wildcard) available! Pulling OLDEST task ", TaskID);
      -+waitlist(Rest);
      .send(coordinator, achieve, process_service(BaseID, TaskID, ReqService, Level)).

+!check_queue(Agent, "wildcard") : waitlist([]) <- true.


// 2. Local/Regional Agent frees up: Trigger the smart search!
+!check_queue(Agent, Type) : waitlist(L) & L \== []
   <- .print("🔔 QUEUE ALERT: ", Agent, " (", Type, ") available! Searching waitlist...");
      !search_queue(Type, L, []). // Start search with an empty accumulator list

+!check_queue(Agent, Type) : waitlist([]) <- true.


// --- Recursive Search Plans ---

// Case A: We searched the whole list and found nothing for this agent.
+!search_queue(SearchType, [], Accumulator)
   <- true. // Do nothing, stay quiet!

// Case B: We found a task that matches the agent's type!
+!search_queue(SearchType, [task(BaseID, TaskID, TaskType, Level) | Rest], Accumulator) : SearchType == TaskType
   <- .print("--> Match found! Pulling ", TaskID, " from waitlist.");
      .concat(Accumulator, Rest, NewList); // Stitch the list back together WITHOUT this task
      -+waitlist(NewList); // Save the updated waitlist
      .send(coordinator, achieve, process_service(BaseID, TaskID, TaskType, Level)). // Send to coordinator

// Case C: The task doesn't match. Skip it and keep searching!
+!search_queue(SearchType, [task(BaseID, TaskID, TaskType, Level) | Rest], Accumulator) : SearchType \== TaskType
   <- .concat(Accumulator, [task(BaseID, TaskID, TaskType, Level)], NewAcc); // Store it safely in the accumulator
      !search_queue(SearchType, Rest, NewAcc). // Run the search again on the rest of the list