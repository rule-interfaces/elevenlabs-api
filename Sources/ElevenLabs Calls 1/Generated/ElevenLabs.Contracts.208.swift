public import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai.Conversations.Messages {
    public struct TextSearch: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Conversations.Messages {
    public var textSearch: ElevenLabs.Path.V1.Convai.Conversations.Messages.TextSearch { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Conversations.Messages.TextSearch {
    public func list(
        textQuery: String,
        agentId: String? = nil,
        visitedAgentIds: [String]? = nil,
        visitedAgentBranchIds: [String]? = nil,
        triggeredProcedureIds: [String]? = nil,
        callSuccessful: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.CallSuccessful? = nil,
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
        excludeStatuses: [ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ExcludeStatuses]? = nil,
        terminationReasons: [String]? = nil,
        pageSize: Int64? = nil,
        summaryMode: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.SummaryMode? = nil,
        conversationInitiationSource: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ConversationInitiationSource? = nil,
        textOnly: Bool? = nil,
        conversationProductType: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.ConversationProductType? = nil,
        branchId: String? = nil,
        versionId: String? = nil,
        topicIds: [String]? = nil,
        sortBy: ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery.SortBy? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MessagesSearchResponse {
        try await self.contract.v1.convai.conversations.messages.textSearch.list(
            ElevenLabsContracts1.V1.Convai.Conversations.Messages.TextSearch.Request.ListQuery(
                textQuery: textQuery,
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
                excludeStatuses: excludeStatuses,
                terminationReasons: terminationReasons,
                pageSize: pageSize,
                summaryMode: summaryMode,
                conversationInitiationSource: conversationInitiationSource,
                textOnly: textOnly,
                conversationProductType: conversationProductType,
                branchId: branchId,
                versionId: versionId,
                topicIds: topicIds,
                sortBy: sortBy,
                cursor: cursor
            )
        )
    }
}
