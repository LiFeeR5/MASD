my_status(available).

// Respond to the Escalation Agent's request if available
+!propose(TaskID, ReqServices)[source(escalation_agent)] : my_status(available)
   <- .print("NATIONAL Military is available! Mobilizing for ", TaskID, "...");
      ETA = 60; 
      .print("My National ETA is ", ETA, " mins. Sending proposal to Escalation Agent.");
      .send(escalation_agent, tell, proposal(TaskID, ETA)).

// If not available, send a high ETA
+!propose(TaskID, ReqServices)[source(escalation_agent)] : not my_status(available)
   <- .print("NATIONAL Military is currently deployed! Cannot respond to ", TaskID);
      .send(escalation_agent, tell, proposal(TaskID, 999)).

// Handle LOCAL level assignments (Always 10s)
+!assign_incident(TaskID, local)
   <- -my_status(available); +my_status(busy);
      .print("🚨 STARTING WORK on escalated local-level incident ", TaskID, "! (10s)");
      .wait(10000);
      .print("✅ FINISHED incident ", TaskID, "! I am available again.");
      -my_status(busy); +my_status(available);
      .my_name(Me); 
      .send(escalation_agent, achieve, check_queue(Me, "wildcard")).

// Handle REGIONAL level assignments (Always 20s)
+!assign_incident(TaskID, regional)
   <- -my_status(available); +my_status(busy);
      .print("🚨 STARTING WORK on escalated regional-level incident ", TaskID, "! (20s)");
      .wait(20000);
      .print("✅ FINISHED incident ", TaskID, "! I am available again.");
      -my_status(busy); +my_status(available);
      .my_name(Me); 
      .send(escalation_agent, achieve, check_queue(Me, "wildcard")).

// Handle NATIONAL level assignments (Always 30s)
+!assign_incident(TaskID, national)
   <- -my_status(available); +my_status(busy);
      .print("🚨 STARTING WORK on national-level incident ", TaskID, "! (30s)");
      .wait(30000);
      .print("✅ FINISHED incident ", TaskID, "! I am available again.");
      -my_status(busy); +my_status(available);
      .my_name(Me); 
      .send(escalation_agent, achieve, check_queue(Me, "wildcard")).