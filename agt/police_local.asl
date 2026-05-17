//Local police service agent
service_type(police).
service_level(local).
!start.
+!start <-
    .print("[police_local] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[police_local] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[police_local] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+!execute_mission(m_local_service_response) <-
    .print("[police_local] Starting local police service mission.");
    !know_local_units_status;
    !know_local_units_position;
    !know_local_units_capabilities;
    !respond_to_local_participation_requests;
    !return_local_proposals;
    .print("[police_local] Local police mission completed.").
+!propose_local_unit <-
    .print("[police_local] Received request for local police unit.");
    !return_local_proposals.
+assignment(Status) <-
    .print("[police_local] Assignment status: ", Status).
+!know_local_units_status <-
    .print("[police_local] Local police status: available.").
+!know_local_units_position <-
    .print("[police_local] Local police position known.").
+!know_local_units_capabilities <-
    .print("[police_local] Local police capabilities known.").
+!respond_to_local_participation_requests <-
    .print("[police_local] Responding to local participation request.").
+!return_local_proposals <-
    .print("[police_local] Returning local police proposal.");
    .send(coordinator_agent, tell, local_proposal(police, available)).
+!saveYourself <-
    .print("[police_local] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
