//National support service agent
!start.
+!start <-
    .print("[national_support_agent] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[national_support_agent] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[national_support_agent] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+!execute_mission(m_national_support) <-
    .print("[national_support_agent] Starting national support mission.");
    !know_military_support_availability;
    !respond_to_national_support_requests;
    !provide_national_level_availability;
    .print("[national_support_agent] National support mission completed.").
+!provide_national_support <-
    .print("[national_support_agent] Received request for national support.");
    !know_military_support_availability;
    !respond_to_national_support_requests;
    !provide_national_level_availability.
+!know_military_support_availability <-
    .print("[national_support_agent] Checking national/military support availability.").
+!respond_to_national_support_requests <-
    .print("[national_support_agent] Responding to national support request.").
+!provide_national_level_availability <-
    .print("[national_support_agent] Providing national support availability.");
    .send(coordinator_agent, tell, national_support_available(available));
    .send(escalation_agent, tell, national_support_available(available)).
+!saveYourself <-
    .print("[national_support_agent] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
