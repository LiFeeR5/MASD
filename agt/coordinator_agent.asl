//Coordinator agent: response_coordinator, situation_assessor, resource_allocator
!start.
+!start <-
    .print("[coordinator_agent] started").
+!adopt_role(R, G, O) <-
    joinWorkspace(O, Ofa);
    organisation::lookupArtifact(G, A);
    organisation::focus(A);
    organisation::adoptRole(R);
    .print("[coordinator_agent] adopted role ", R, " in group ", G).
+!acceptScheme(S, M) <-
    organisation::lookupArtifact(S, ScArtId);
    organisation::commitMission(M)[artifact_id(ScArtId)];
    .print("[coordinator_agent] committed to mission ", M, " in scheme ", S);
    !execute_mission(M).
+incident_requirements(FireNeed, MedicalNeed, PoliceNeed, Severity) <-
    .print("[coordinator_agent] Received incident requirements: ", FireNeed, ", ", MedicalNeed, ", ", PoliceNeed, ", severity=", Severity).
+local_proposal(Service, Status) <-
    .print("[coordinator_agent] Received local proposal from ", Service, ": ", Status).
+regional_proposal(Service, Status) <-
    .print("[coordinator_agent] Received regional proposal from ", Service, ": ", Status).
+national_support_available(Status) <-
    .print("[coordinator_agent] National support status: ", Status).
+replanning_proposal(Action) <-
    .print("[coordinator_agent] Received replanning proposal: ", Action).
//Mission: m_response_coordination
+!execute_mission(m_response_coordination) <-
    .print("[coordinator_agent] Starting response coordination mission.");
    !request_local_units;
    !receive_candidate_proposals;
    !send_candidate_proposals_to_situation_assessor;
    !receive_feasible_candidate_proposals;
    !compare_feasible_candidate_proposals;
    !rank_feasible_candidate_proposals;
    !request_additional_support;
    !send_ranked_feasible_proposals_to_resource_allocator;
    !receive_final_assignment_decision;
    !communicate_acceptance_refusal_to_services;
    .print("[coordinator_agent] Response coordination mission completed.").
+!request_local_units <-
    .print("[coordinator_agent] Requesting local units.");
    .send(ambulance_local, achieve, propose_local_unit);
    .send(police_local, achieve, propose_local_unit);
    .send(fire_local, achieve, propose_local_unit).
+!receive_candidate_proposals <-
    .print("[coordinator_agent] Receiving candidate proposals from services.").
+!send_candidate_proposals_to_situation_assessor <-
    .print("[coordinator_agent] Sending candidate proposals to situation assessor.").
+!receive_feasible_candidate_proposals <-
    .print("[coordinator_agent] Receiving feasible candidate proposals.").
+!compare_feasible_candidate_proposals <-
    .print("[coordinator_agent] Comparing feasible candidate proposals.").
+!rank_feasible_candidate_proposals <-
    .print("[coordinator_agent] Ranking feasible candidate proposals.").
+!request_additional_support <-
    .print("[coordinator_agent] Deciding whether additional support is needed.");
    !request_regional_support_for_organization.
+!request_regional_support_for_organization <-
    .print("[coordinator_agent] Requesting regional support.");
    .send(regional_ambulance_agent, achieve, propose_regional_unit);
    .send(regional_police_agent, achieve, propose_regional_unit);
    .send(regional_fire_agent, achieve, propose_regional_unit).
+!request_national_support <-
    .print("[coordinator_agent] Requesting national support.");
    .send(national_support_agent, achieve, provide_national_support).
+!send_ranked_feasible_proposals_to_resource_allocator <-
    .print("[coordinator_agent] Sending ranked proposals to resource allocator.").
+!receive_final_assignment_decision <-
    .print("[coordinator_agent] Receiving final assignment decision.").
+!communicate_acceptance_refusal_to_services <-
    .print("[coordinator_agent] Communicating acceptance/refusal to services.");
    .send(ambulance_local, tell, assignment(accepted));
    .send(police_local, tell, assignment(accepted));
    .send(fire_local, tell, assignment(accepted));
    .send(incident_agent, tell, assigned_services(local_services)).
//Mission: m_situation_assessment
+!execute_mission(m_situation_assessment) <-
    .print("[coordinator_agent] Starting situation assessment mission.");
    !receive_candidate_proposals_for_assessment;
    !evaluate_if_candidate_unit_is_appropriate;
    !estimate_travel_time;
    !evaluate_route_conditions;
    !estimate_intervention_time;
    !estimate_needed_resources;
    !evaluate_response_feasibility;
    !return_feasible_candidate_proposals;
    .print("[coordinator_agent] Situation assessment mission completed.").
+!receive_candidate_proposals_for_assessment <-
    .print("[coordinator_agent] Receiving candidate proposals for assessment.").
+!evaluate_if_candidate_unit_is_appropriate <-
    .print("[coordinator_agent] Evaluating if candidate unit is appropriate.").
+!estimate_travel_time <-
    .print("[coordinator_agent] Estimating travel time.").
+!evaluate_route_conditions <-
    .print("[coordinator_agent] Evaluating route conditions.").
+!estimate_intervention_time <-
    .print("[coordinator_agent] Estimating intervention time.").
+!estimate_needed_resources <-
    .print("[coordinator_agent] Estimating needed resources.").
+!evaluate_response_feasibility <-
    .print("[coordinator_agent] Evaluating response feasibility.").
+!return_feasible_candidate_proposals <-
    .print("[coordinator_agent] Returning feasible candidate proposals.").
//Mission: m_resource_allocation
+!execute_mission(m_resource_allocation) <-
    .print("[coordinator_agent] Starting resource allocation mission.");
    !receive_ranked_feasible_proposals;
    !select_units_to_assign;
    !make_final_assignment_decision;
    !assign_selected_units_to_incident;
    !reject_non_selected_units;
    !inform_response_coordinator_about_assignment;
    !coordinate_large_scale_resource_allocation;
    .print("[coordinator_agent] Resource allocation mission completed.").
+!receive_ranked_feasible_proposals <-
    .print("[coordinator_agent] Receiving ranked feasible proposals.").
+!select_units_to_assign <-
    .print("[coordinator_agent] Selecting units to assign.").
+!make_final_assignment_decision <-
    .print("[coordinator_agent] Making final assignment decision.").
+!assign_selected_units_to_incident <-
    .print("[coordinator_agent] Assigning selected units to incident.").
+!reject_non_selected_units <-
    .print("[coordinator_agent] Rejecting non-selected units.").
+!inform_response_coordinator_about_assignment <-
    .print("[coordinator_agent] Informing response coordinator about assignment.").
+!coordinate_large_scale_resource_allocation <-
    .print("[coordinator_agent] Coordinating large-scale resource allocation if needed.").
+!saveYourself <-
    .print("[coordinator_agent] saving state").
{ include("$jacamoJar/templates/common-cartago.asl") }
{ include("$jacamoJar/templates/common-moise.asl") }
