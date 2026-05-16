my_status(available).

// 1. Matches type and available
+!propose(TaskID, ReqService)[source(coordinator)] : my_type(ReqService) & my_status(available)
   <- .print("I am a ", ReqService, " and I am available! Calculating ETA...");
      .random(R);
      ETA = math.round((R * 9) + 1); 
      .print("My ETA is ", ETA, " mins. Sending proposal to Coordinator.");
      .send(coordinator, tell, proposal(TaskID, ETA)).

// 2. Matches type but busy
+!propose(TaskID, ReqService)[source(coordinator)] : my_type(ReqService) & not my_status(available)
   <- .print("I am a ", ReqService, " but I am currently busy!");
      .send(coordinator, tell, proposal(TaskID, 999)).

// 3. DOES NOT match type -> Ignore entirely!
+!propose(TaskID, ReqService)[source(coordinator)] : not my_type(ReqService)
   <- true.

// Handle LOCAL level assignments (Always 10s)
+!assign_incident(TaskID, local)
   <- -my_status(available); +my_status(busy);
      +working_on(TaskID); // <-- SELF AWARENESS: Memorize the exact fire!
      .print("🚨 STARTING WORK on local-level incident ", TaskID, "! (10s)");
      .wait(10000);
      .print("✅ FINISHED incident ", TaskID, "! I am available again.");
      -working_on(TaskID); // <-- FORGET IT when done
      -my_status(busy); +my_status(available);
      .my_name(Me); 
      ?my_type(MyType);
      .send(escalation_agent, achieve, check_queue(Me, MyType)).

// THE NEW SPECIAL INTENTION
+!hold_the_line(TaskID)[source(coordinator)] : working_on(TaskID)
   <- .drop_intention(assign_incident(TaskID, local));
      -working_on(TaskID);
      .print("🔥 Situation escalated! Holding the line until it's over!");
      .wait(30000); 
      .print("✅ FINISHED incident ", TaskID, "! I am available again.");
      -my_status(busy); +my_status(available);
      .my_name(Me); 
      ?my_type(MyType);
      .send(escalation_agent, achieve, check_queue(Me, MyType)).

// If I receive 'hold_the_line' for a fire I am NOT at, ignore it!
+!hold_the_line(TaskID)[source(coordinator)] : not working_on(TaskID)
   <- true.