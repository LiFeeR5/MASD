// Emergency response launcher agent

!launchSystem.

+!createAgent(A, File) <-
    .create_agent(A, File, [beliefBaseClass("jason.bb.TextPersistentBB")]).

+!killAgent(A) <-
    .send(A, achieve, saveYourself);
    .wait(1000);
    .kill_agent(A).

+!create_organisation(Ofa) <-
    organisation::makeArtifact(org, "ora4mas.nopl.OrgBoard", ["src/org/org.xml"], OIa)[wid(Ofa)];
    organisation::focus(OIa);
    .

+!create_group <-
    .print("DEBUG: Creating organisational groups...");

    organisation::createGroup(emergency_response_group, emergency_response_group, EmergencyGid);
    organisation::focus(EmergencyGid);

    organisation::createGroup(call_triage_group, call_triage_group, TriageGid);
    organisation::focus(TriageGid);

    organisation::createGroup(incident_organization_group, incident_organization_group, IncidentOrgGid);
    organisation::focus(IncidentOrgGid);

    organisation::createGroup(during_incident_organization_group, during_incident_organization_group, DuringIncidentGid);
    organisation::focus(DuringIncidentGid);

    organisation::createGroup(local_services_group, local_services_group, LocalGid);
    organisation::focus(LocalGid);

    organisation::createGroup(regional_services_group, regional_services_group, RegionalGid);
    organisation::focus(RegionalGid);

    organisation::createGroup(national_support_group, national_support_group, NationalGid);
    organisation::focus(NationalGid);

    organisation::createGroup(replanning_group, replanning_group, ReplanningGid);
    organisation::focus(ReplanningGid);
    .

-!create_group[error(E), error_msg(M), reason(R)] <-
    .print("** Error ", E, " creating group: ", M, ". Reason: ", R);
    .

+!create_scheme <-
    .print("DEBUG: Creating emergency response schemes...");

    organisation::createScheme("triage_scheme", triage_scheme, TriageSid);
    organisation::focus(TriageSid);
    organisation::addScheme("triage_scheme");

    organisation::createScheme("incident_organization_scheme", incident_organization_scheme, IncidentOrgSid);
    organisation::focus(IncidentOrgSid);
    organisation::addScheme("incident_organization_scheme");

    organisation::createScheme("incident_management_scheme", incident_management_scheme, IncidentSid);
    organisation::focus(IncidentSid);
    organisation::addScheme("incident_management_scheme");

    organisation::createScheme("escalation_scheme", escalation_scheme, EscalationSid);
    organisation::focus(EscalationSid);
    organisation::addScheme("escalation_scheme");

    organisation::createScheme("local_services_scheme", local_services_scheme, LocalServicesSid);
    organisation::focus(LocalServicesSid);
    organisation::addScheme("local_services_scheme");

    organisation::createScheme("regional_services_scheme", regional_services_scheme, RegionalServicesSid);
    organisation::focus(RegionalServicesSid);
    organisation::addScheme("regional_services_scheme");

    organisation::createScheme("national_support_scheme", national_support_scheme, NationalSupportSid);
    organisation::focus(NationalSupportSid);
    organisation::addScheme("national_support_scheme");

    organisation::createScheme("replanning_scheme", replanning_scheme, ReplanningSid);
    organisation::focus(ReplanningSid);
    organisation::addScheme("replanning_scheme");
    .

-!create_scheme[error(E), error_msg(M), reason(R)] <-
    .print("** Error ", E, " creating scheme: ", M, ". Reason: ", R);
    .

+!create_agents <-
    .print("DEBUG: Creating agents...");

    !createAgent(triage_agent, "triage_agent.asl");
    !createAgent(incident_agent, "incident_agent.asl");
    !createAgent(coordinator_agent, "coordinator_agent.asl");

    !createAgent(ambulance_local, "ambulance_local.asl");
    !createAgent(police_local, "police_local.asl");
    !createAgent(fire_local, "fire_local.asl");

    !createAgent(regional_ambulance_agent, "regional_ambulance_agent.asl");
    !createAgent(regional_police_agent, "regional_police_agent.asl");
    !createAgent(regional_fire_agent, "regional_fire_agent.asl");

    !createAgent(national_support_agent, "national_support_agent.asl");
    !createAgent(escalation_agent, "escalation_agent.asl");
    !createAgent(replanning_agent, "replanning_agent.asl");

    .wait(1000);

    .print("DEBUG: Asking agents to adopt roles...");

    // Call triage group
    .send(triage_agent, achieve, adopt_role(triage_coordinator, call_triage_group, orgWks));

    // Incident organization group
    .send(coordinator_agent, achieve, adopt_role(response_coordinator, incident_organization_group, orgWks));
    .send(coordinator_agent, achieve, adopt_role(situation_assessor, incident_organization_group, orgWks));
    .send(coordinator_agent, achieve, adopt_role(resource_allocator, incident_organization_group, orgWks));

    // During incident organization group
    .send(incident_agent, achieve, adopt_role(incident_manager, during_incident_organization_group, orgWks));
    .send(escalation_agent, achieve, adopt_role(escalation_manager, during_incident_organization_group, orgWks));

    // Local services group
    .send(ambulance_local, achieve, adopt_role(ambulance_service, local_services_group, orgWks));
    .send(police_local, achieve, adopt_role(police_service, local_services_group, orgWks));
    .send(fire_local, achieve, adopt_role(fire_service, local_services_group, orgWks));

    // Regional services group
    .send(regional_ambulance_agent, achieve, adopt_role(ambulance_service, regional_services_group, orgWks));
    .send(regional_police_agent, achieve, adopt_role(police_service, regional_services_group, orgWks));
    .send(regional_fire_agent, achieve, adopt_role(fire_service, regional_services_group, orgWks));

    // National support group
    .send(national_support_agent, achieve, adopt_role(national_support_service, national_support_group, orgWks));

    // Replanning group
    .send(replanning_agent, achieve, adopt_role(replanning_manager, replanning_group, orgWks));
    .

+!create_artifact <-
    .print("DEBUG: No environment artifacts created yet.");
    .

+!launchSystem <-
    createWorkspace(orgWks);
    joinWorkspace(orgWks, Ofa);

    !create_organisation(Ofa);
    !create_group;
    !create_scheme;
    !create_agents;

    .wait(2000);

    .print("DEBUG: Asking agents to accept missions...");

    // Triage
    .send(triage_agent, achieve, acceptScheme(triage_scheme, m_triage));

    // Incident organization
    .send(coordinator_agent, achieve, acceptScheme(incident_organization_scheme, m_response_coordination));
    .send(coordinator_agent, achieve, acceptScheme(incident_organization_scheme, m_situation_assessment));
    .send(coordinator_agent, achieve, acceptScheme(incident_organization_scheme, m_resource_allocation));

    // Incident management
    .send(incident_agent, achieve, acceptScheme(incident_management_scheme, m_incident_management));

    // Escalation
    .send(escalation_agent, achieve, acceptScheme(escalation_scheme, m_escalation));

    // Local services
    .send(ambulance_local, achieve, acceptScheme(local_services_scheme, m_local_service_response));
    .send(police_local, achieve, acceptScheme(local_services_scheme, m_local_service_response));
    .send(fire_local, achieve, acceptScheme(local_services_scheme, m_local_service_response));

    // Regional services
    .send(regional_ambulance_agent, achieve, acceptScheme(regional_services_scheme, m_regional_service_response));
    .send(regional_police_agent, achieve, acceptScheme(regional_services_scheme, m_regional_service_response));
    .send(regional_fire_agent, achieve, acceptScheme(regional_services_scheme, m_regional_service_response));

    // National support
    .send(national_support_agent, achieve, acceptScheme(national_support_scheme, m_national_support));

    // Replanning
    .send(replanning_agent, achieve, acceptScheme(replanning_scheme, m_replanning));

    !create_artifact;
    .

+!destroySystem <-
    .print("DEBUG: Destroying emergency response system...");

    organisation::lookupArtifact(triage_scheme, TriageSid);
    organisation::disposeArtifact(TriageSid);

    organisation::lookupArtifact(incident_organization_scheme, IncidentOrgSid);
    organisation::disposeArtifact(IncidentOrgSid);

    organisation::lookupArtifact(incident_management_scheme, IncidentSid);
    organisation::disposeArtifact(IncidentSid);

    organisation::lookupArtifact(escalation_scheme, EscalationSid);
    organisation::disposeArtifact(EscalationSid);

    organisation::lookupArtifact(local_services_scheme, LocalServicesSid);
    organisation::disposeArtifact(LocalServicesSid);

    organisation::lookupArtifact(regional_services_scheme, RegionalServicesSid);
    organisation::disposeArtifact(RegionalServicesSid);

    organisation::lookupArtifact(national_support_scheme, NationalSupportSid);
    organisation::disposeArtifact(NationalSupportSid);

    organisation::lookupArtifact(replanning_scheme, ReplanningSid);
    organisation::disposeArtifact(ReplanningSid);

    organisation::lookupArtifact(replanning_group, ReplanningGid);
    organisation::disposeArtifact(ReplanningGid);

    organisation::lookupArtifact(national_support_group, NationalGid);
    organisation::disposeArtifact(NationalGid);

    organisation::lookupArtifact(regional_services_group, RegionalGid);
    organisation::disposeArtifact(RegionalGid);

    organisation::lookupArtifact(local_services_group, LocalGid);
    organisation::disposeArtifact(LocalGid);

    organisation::lookupArtifact(during_incident_organization_group, DuringIncidentGid);
    organisation::disposeArtifact(DuringIncidentGid);

    organisation::lookupArtifact(incident_organization_group, IncidentOrgGid);
    organisation::disposeArtifact(IncidentOrgGid);

    organisation::lookupArtifact(call_triage_group, TriageGid);
    organisation::disposeArtifact(TriageGid);

    organisation::lookupArtifact(emergency_response_group, EmergencyGid);
    organisation::disposeArtifact(EmergencyGid);

    organisation::lookupArtifact(org, OIa);
    organisation::disposeArtifact(OIa);

    !killAgent(triage_agent);
    !killAgent(incident_agent);
    !killAgent(coordinator_agent);

    !killAgent(ambulance_local);
    !killAgent(police_local);
    !killAgent(fire_local);

    !killAgent(regional_ambulance_agent);
    !killAgent(regional_police_agent);
    !killAgent(regional_fire_agent);

    !killAgent(national_support_agent);
    !killAgent(escalation_agent);
    !killAgent(replanning_agent);
    .

{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
{ include("$moiseJar/asl/org-obedient.asl") }
