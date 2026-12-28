public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON

extension ElevenLabs.Path.V1.Convai {
    public struct Conversations: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var conversations: ElevenLabs.Path.V1.Convai.Conversations { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Conversations {
    public func list(
        cursor: String? = nil,
        agentId: String? = nil,
        visitedAgentIds: [String]? = nil,
        visitedAgentBranchIds: [String]? = nil,
        triggeredProcedureIds: [String]? = nil,
        callSuccessful: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.CallSuccessful? = nil,
        callStartBeforeUnix: Int64? = nil,
        callStartAfterUnix: Int64? = nil,
        callDurationMinSecs: Int64? = nil,
        callDurationMaxSecs: Int64? = nil,
        ratingMax: Int64? = nil,
        ratingMin: Int64? = nil,
        hasFeedbackComment: Bool? = nil,
        userId: String? = nil,
        evaluationParams: [String]? = nil,
        dataCollectionParams: [String]? = nil,
        dynamicVariableParams: [String]? = nil,
        dataCollectionFilter: String? = nil,
        dynamicVariableFilter: String? = nil,
        dataCollectionIds: [String]? = nil,
        evaluationCriteriaIds: [String]? = nil,
        toolNames: [String]? = nil,
        toolNamesSuccessful: [String]? = nil,
        toolNamesErrored: [String]? = nil,
        toolIds: [String]? = nil,
        toolIdsSuccessful: [String]? = nil,
        toolIdsErrored: [String]? = nil,
        includeInvalidToolCalls: Bool? = nil,
        mainLanguages: [String]? = nil,
        phoneNumberIds: [String]? = nil,
        whatsappPhoneNumberIds: [String]? = nil,
        pageSize: Int64? = nil,
        summaryMode: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.SummaryMode? = nil,
        search: String? = nil,
        conversationInitiationSource: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ConversationInitiationSource? = nil,
        textOnly: Bool? = nil,
        conversationProductType: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ConversationProductType? = nil,
        branchId: String? = nil,
        versionId: String? = nil,
        parentConversationId: String? = nil,
        topicIds: [String]? = nil,
        excludeStatuses: [ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.ExcludeStatuses]? = nil,
        tagIds: [String]? = nil,
        workflowNodeEnteredId: String? = nil,
        terminationReasons: [String]? = nil,
        guardrailTypes: [ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.GuardrailTypes]? = nil,
        customGuardrailNames: [String]? = nil,
        sortDirection: ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery.SortDirection? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConversationsPageResponseModel {
        try await self.contract.v1.convai.conversations.list(
            ElevenLabsContracts1.V1.Convai.Conversations.Request.ListQuery(
                cursor: cursor,
                agentId: agentId,
                visitedAgentIds: visitedAgentIds,
                visitedAgentBranchIds: visitedAgentBranchIds,
                triggeredProcedureIds: triggeredProcedureIds,
                callSuccessful: callSuccessful,
                callStartBeforeUnix: callStartBeforeUnix,
                callStartAfterUnix: callStartAfterUnix,
                callDurationMinSecs: callDurationMinSecs,
                callDurationMaxSecs: callDurationMaxSecs,
                ratingMax: ratingMax,
                ratingMin: ratingMin,
                hasFeedbackComment: hasFeedbackComment,
                userId: userId,
                evaluationParams: evaluationParams,
                dataCollectionParams: dataCollectionParams,
                dynamicVariableParams: dynamicVariableParams,
                dataCollectionFilter: dataCollectionFilter,
                dynamicVariableFilter: dynamicVariableFilter,
                dataCollectionIds: dataCollectionIds,
                evaluationCriteriaIds: evaluationCriteriaIds,
                toolNames: toolNames,
                toolNamesSuccessful: toolNamesSuccessful,
                toolNamesErrored: toolNamesErrored,
                toolIds: toolIds,
                toolIdsSuccessful: toolIdsSuccessful,
                toolIdsErrored: toolIdsErrored,
                includeInvalidToolCalls: includeInvalidToolCalls,
                mainLanguages: mainLanguages,
                phoneNumberIds: phoneNumberIds,
                whatsappPhoneNumberIds: whatsappPhoneNumberIds,
                pageSize: pageSize,
                summaryMode: summaryMode,
                search: search,
                conversationInitiationSource: conversationInitiationSource,
                textOnly: textOnly,
                conversationProductType: conversationProductType,
                branchId: branchId,
                versionId: versionId,
                parentConversationId: parentConversationId,
                topicIds: topicIds,
                excludeStatuses: excludeStatuses,
                tagIds: tagIds,
                workflowNodeEnteredId: workflowNodeEnteredId,
                terminationReasons: terminationReasons,
                guardrailTypes: guardrailTypes,
                customGuardrailNames: customGuardrailNames,
                sortDirection: sortDirection
            )
        )
    }

    public func create(
        agent: ElevenLabs.AgentMessagesPersistedAgent,
        environment: String? = nil,
        userId: String? = nil,
        dynamicVariables: JSON? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentConversationResponse {
        try await self.contract.v1.convai.conversations.create(
            ElevenLabsContracts1.V1.Convai.Conversations.Request.Create(agent: agent, environment: environment, userId: userId, dynamicVariables: dynamicVariables)
        )
    }
}
