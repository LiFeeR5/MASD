//Local fire service agent
service_type(fire).
service_level(local).
!start.
+!start <-
    .print("[fire_local] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[fire_local] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[fire_local] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+!execute_mission(m_local_service_response) <-
    .print("[fire_local] Starting local fire service mission.");
    !know_local_units_status;
    !know_local_units_position;
    !know_local_units_capabilities;
    !respond_to_local_participation_requests;
    !return_local_proposals;
    .print("[fire_local] Local fire mission completed.").
+!propose_local_unit <-
    .print("[fire_local] Received request for local fire unit.");
    !return_local_proposals.
+assignment(Status) <-
    .print("[fire_local] Assignment status: ", Status).
+!know_local_units_status <-
    .print("[fire_local] Local fire status: available.").
+!know_local_units_position <-
    .print("[fire_local] Local fire position known.").
+!know_local_units_capabilities <-
    .print("[fire_local] Local fire capabilities known.").
+!respond_to_local_participation_requests <-
    .print("[fire_local] Responding to local participation request.").
+!return_local_proposals <-
    .print("[fire_local] Returning local fire proposal.");
    .send(coordinator_agent, tell, local_proposal(fire, available)).
+!saveYourself <-
    .print("[fire_local] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
