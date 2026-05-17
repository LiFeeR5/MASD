//Escalation manager agent
!start.
+!start <-
    .print("[escalation_agent] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[escalation_agent] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[escalation_agent] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+incident_report(Severity) <-
    .print("[escalation_agent] Received incident report with severity: ", Severity).
+national_support_available(Status) <-
    .print("[escalation_agent] National support status: ", Status).
+!execute_mission(m_escalation) <-
    .print("[escalation_agent] Starting escalation mission.");
    !detect_escalation_condition;
    !handle_escalation_if_needed;
    .print("[escalation_agent] Escalation mission completed.").
+!detect_escalation_condition <-
    .print("[escalation_agent] Detecting escalation condition.").
+!handle_escalation_if_needed <-
    .print("[escalation_agent] Handling escalation if needed.");
    !perform_escalation.
+!perform_escalation <-
    .print("[escalation_agent] Performing escalation.");
    !trigger_level_transition;
    !handle_escalation_level.
+!trigger_level_transition <-
    .print("[escalation_agent] Triggering level transition.").
+!handle_escalation_level <-
    .print("[escalation_agent] Escalating to regional and national response.");
    !escalate_to_regional_response;
    !escalate_to_national_response.
+!escalate_to_regional_response <-
    .print("[escalation_agent] Requesting regional response.");
    .send(regional_ambulance_agent, achieve, propose_regional_unit);
    .send(regional_police_agent, achieve, propose_regional_unit);
    .send(regional_fire_agent, achieve, propose_regional_unit).
+!escalate_to_national_response <-
    .print("[escalation_agent] Requesting national response.");
    .send(national_support_agent, achieve, provide_national_support).
+!saveYourself <-
    .print("[escalation_agent] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
