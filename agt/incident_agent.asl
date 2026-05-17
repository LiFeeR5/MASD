//Incident manager agent
!start.
+!start <-
    .print("[incident_agent] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[incident_agent] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[incident_agent] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+incident_report(Severity) <-
    .print("[incident_agent] Received incident report with severity: ", Severity).
+assigned_services(Services) <-
    .print("[incident_agent] Assigned services: ", Services).
+replanning_proposal(Action) <-
    .print("[incident_agent] Received replanning proposal: ", Action).
+!execute_mission(m_incident_management) <-
    .print("[incident_agent] Starting incident management mission.");
    !update_incident_priority;
    !track_incident_evolution;
    !ensure_required_services_arrive;
    !detect_completion_conditions;
    !close_incident;
    .print("[incident_agent] Incident management mission completed.").
+!update_incident_priority <-
    .print("[incident_agent] Updating incident priority.").
+!track_incident_evolution <-
    .print("[incident_agent] Tracking incident evolution.").
+!ensure_required_services_arrive <-
    .print("[incident_agent] Ensuring required services arrive.").
+!detect_completion_conditions <-
    .print("[incident_agent] Detecting completion conditions.").
+!close_incident <-
    .print("[incident_agent] Closing incident.");
    .send(replanning_agent, tell, incident_closed).
+!saveYourself <-
    .print("[incident_agent] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
