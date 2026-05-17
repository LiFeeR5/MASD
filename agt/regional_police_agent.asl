//Regional police service agent
service_type(police).
service_level(regional).
!start.
+!start <-
    .print("[regional_police_agent] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[regional_police_agent] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[regional_police_agent] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+!execute_mission(m_regional_service_response) <-
    .print("[regional_police_agent] Starting regional police service mission.");
    !know_regional_units_status;
    !know_regional_units_position;
    !know_regional_units_capabilities;
    !respond_to_regional_participation_requests;
    !return_regional_proposals;
    .print("[regional_police_agent] Regional police mission completed.").
+!propose_regional_unit <-
    .print("[regional_police_agent] Received request for regional police unit.");
    !return_regional_proposals.
+!know_regional_units_status <-
    .print("[regional_police_agent] Regional police status: available.").
+!know_regional_units_position <-
    .print("[regional_police_agent] Regional police position known.").
+!know_regional_units_capabilities <-
    .print("[regional_police_agent] Regional police capabilities known.").
+!respond_to_regional_participation_requests <-
    .print("[regional_police_agent] Responding to regional participation request.").
+!return_regional_proposals <-
    .print("[regional_police_agent] Returning regional police proposal.");
    .send(coordinator_agent, tell, regional_proposal(police, available)).
+!saveYourself <-
    .print("[regional_police_agent] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
