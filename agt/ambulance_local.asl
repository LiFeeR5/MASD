//Local ambulance service agent
service_type(ambulance).
service_level(local).
!start.
+!start <-
    .print("[ambulance_local] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[ambulance_local] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[ambulance_local] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+!execute_mission(m_local_service_response) <-
    .print("[ambulance_local] Starting local ambulance service mission.");
    !know_local_units_status;
    !know_local_units_position;
    !know_local_units_capabilities;
    !respond_to_local_participation_requests;
    !return_local_proposals;
    .print("[ambulance_local] Local ambulance mission completed.").
+!propose_local_unit <-
    .print("[ambulance_local] Received request for local ambulance unit.");
    !return_local_proposals.
+assignment(Status) <-
    .print("[ambulance_local] Assignment status: ", Status).
+!know_local_units_status <-
    .print("[ambulance_local] Local ambulance status: available.").
+!know_local_units_position <-
    .print("[ambulance_local] Local ambulance position known.").
+!know_local_units_capabilities <-
    .print("[ambulance_local] Local ambulance capabilities known.").
+!respond_to_local_participation_requests <-
    .print("[ambulance_local] Responding to local participation request.").
+!return_local_proposals <-
    .print("[ambulance_local] Returning local ambulance proposal.");
    .send(coordinator_agent, tell, local_proposal(ambulance, available)).
+!saveYourself <-
    .print("[ambulance_local] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
