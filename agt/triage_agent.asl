//Triage agent
!start.
+!start <-
    .print("[triage_agent] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[triage_agent] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[triage_agent] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+!execute_mission(m_triage) <-
    .print("[triage_agent] Starting triage mission.");
    !receive_emergency_report;
    !classify_incident_type;
    !assess_incident_severity;
    !identify_required_services;
    !determine_emergency_level;
    !publish_incident_requirements;
    .print("[triage_agent] Triage mission completed.").
+!receive_emergency_report <-
    .print("[triage_agent] Receiving emergency report.").
+!classify_incident_type <-
    .print("[triage_agent] Classifying incident type.").
+!assess_incident_severity <-
    .print("[triage_agent] Assessing incident severity.").
+!identify_required_services <-
    .print("[triage_agent] Identifying required services.").
+!determine_emergency_level <-
    .print("[triage_agent] Determining emergency level.").
+!publish_incident_requirements <-
    .print("[triage_agent] Publishing incident requirements.");
    .send(coordinator_agent, tell, incident_requirements(fire, medical, police, high));
    .send(incident_agent, tell, incident_report(high));
    .send(escalation_agent, tell, incident_report(high)).
+!saveYourself <-
    .print("[triage_agent] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
