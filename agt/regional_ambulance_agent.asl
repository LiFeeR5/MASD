//Regional ambulance service agent
service_type(ambulance).
service_level(regional).
!start.
+!start <-
    .print("[regional_ambulance_agent] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[regional_ambulance_agent] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[regional_ambulance_agent] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+!execute_mission(m_regional_service_response) <-
    .print("[regional_ambulance_agent] Starting regional ambulance service mission.");
    !know_regional_units_status;
    !know_regional_units_position;
    !know_regional_units_capabilities;
    !respond_to_regional_participation_requests;
    !return_regional_proposals;
    .print("[regional_ambulance_agent] Regional ambulance mission completed.").
+!propose_regional_unit <-
    .print("[regional_ambulance_agent] Received request for regional ambulance unit.");
    !return_regional_proposals.
+!know_regional_units_status <-
    .print("[regional_ambulance_agent] Regional ambulance status: available.").
+!know_regional_units_position <-
    .print("[regional_ambulance_agent] Regional ambulance position known.").
+!know_regional_units_capabilities <-
    .print("[regional_ambulance_agent] Regional ambulance capabilities known.").
+!respond_to_regional_participation_requests <-
    .print("[regional_ambulance_agent] Responding to regional participation request.").
+!return_regional_proposals <-
    .print("[regional_ambulance_agent] Returning regional ambulance proposal.");
    .send(coordinator_agent, tell, regional_proposal(ambulance, available)).
+!saveYourself <-
    .print("[regional_ambulance_agent] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
