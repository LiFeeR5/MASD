//Replanning manager agent
!start.
+!start <-
    .print("[replanning_agent] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[replanning_agent] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[replanning_agent] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+incident_closed <-
    .print("[replanning_agent] Incident closed. No replanning needed for this incident.").
+!execute_mission(m_replanning) <-
    .print("[replanning_agent] Starting replanning mission.");
    !detect_conflicts_between_incidents;
    !handle_replanning_if_needed;
    .print("[replanning_agent] Replanning mission completed.").
+!detect_conflicts_between_incidents <-
    .print("[replanning_agent] Detecting conflicts between incidents.").
+!handle_replanning_if_needed <-
    .print("[replanning_agent] Handling replanning if needed.");
    !perform_unit_reassignment_evaluation.
+!perform_unit_reassignment_evaluation <-
    .print("[replanning_agent] Performing unit reassignment evaluation.");
    !evaluate_unit_reassignment;
    !propose_unit_reassignment.
+!evaluate_unit_reassignment <-
    .print("[replanning_agent] Evaluating unit reassignment.").
+!propose_unit_reassignment <-
    .print("[replanning_agent] Proposing unit reassignment.");
    .send(coordinator_agent, tell, replanning_proposal(reassign_units));
    .send(incident_agent, tell, replanning_proposal(reassign_units)).
+!saveYourself <-
    .print("[replanning_agent] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
