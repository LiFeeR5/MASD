my_status(available).

// 1. Matches type and available
+!propose(TaskID, ReqService)[source(escalation_agent)] : my_type(ReqService) & my_status(available)
   <- .print("I am a ", ReqService, " and I am available! Calculating ETA...");
      .random(R);
      ETA = math.round((R * 9) + 1); 
      .print("My ETA is ", ETA, " mins. Sending proposal to Coordinator.");
      .send(escalation_agent, tell, proposal(TaskID, ETA)).

// 2. Matches type but busy
+!propose(TaskID, ReqService)[source(escalation_agent)] : my_type(ReqService) & not my_status(available)
   <- .print("I am a ", ReqService, " but I am currently busy!");
      .send(escalation_agent, tell, proposal(TaskID, 999)).

// 3. DOES NOT match type -> Ignore entirely!
+!propose(TaskID, ReqService)[source(escalation_agent)] : not my_type(ReqService)
   <- true.

// Handle REGIONAL level assignments (Always 20s)
+!assign_incident(TaskID, regional)
   <- -my_status(available); +my_status(busy);
      +working_on(TaskID); // <-- SELF AWARENESS
      .print("🚨 STARTING WORK on regional-level incident ", TaskID, "! (20s)");
      .wait(20000);
      .print("✅ FINISHED incident ", TaskID, "! I am available again.");
      -working_on(TaskID);
      -my_status(busy); +my_status(available);
      .my_name(Me); 
      ?my_type(MyType);
      .send(escalation_agent, achieve, check_queue(Me, MyType)).

// Handle ESCALATED LOCAL level assignments (10s)
+!assign_incident(TaskID, local)
   <- -my_status(available); +my_status(busy);
      +working_on(TaskID); // <-- SELF AWARENESS
      .print("🚨 STARTING WORK on escalated local-level incident ", TaskID, "! (10s)");
      .wait(10000);
      .print("✅ FINISHED incident ", TaskID, "! I am available again.");
      -working_on(TaskID);
      -my_status(busy); +my_status(available);
      .my_name(Me); 
      ?my_type(MyType);
      .send(escalation_agent, achieve, check_queue(Me, MyType)).

// THE NEW SPECIAL INTENTION
+!hold_the_line(TaskID)[source(coordinator)] : working_on(TaskID)
   <- .drop_intention(assign_incident(TaskID, _));
      -working_on(TaskID);
      .print("🔥 Situation escalated! Holding the line until it's over!");
      .wait(30000); 
      .print("✅ FINISHED incident ", TaskID, "! I am available again.");
      -my_status(busy); +my_status(available);
      .my_name(Me); 
      ?my_type(MyType);
      .send(escalation_agent, achieve, check_queue(Me, MyType)).

// Ignore it if not there
+!hold_the_line(TaskID)[source(coordinator)] : not working_on(TaskID)
   <- true.