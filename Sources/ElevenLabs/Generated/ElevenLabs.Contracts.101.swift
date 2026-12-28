public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Support {
    public struct Tickets: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Support {
    public var tickets: ElevenLabs.Path.V1.Support.Tickets { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Support.Tickets {
    public func list(
        pageSize: Int64? = nil,
        cursor: String? = nil,
        search: String? = nil,
        status: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Status]? = nil,
        priority: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.Priority]? = nil,
        slaStatus: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SlaStatus]? = nil,
        deadlineStatus: [ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.DeadlineStatus]? = nil,
        requesterUserId: [String]? = nil,
        assigneeId: [String]? = nil,
        tagIds: [String]? = nil,
        unassigned: Bool? = nil,
        sortDirection: ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery.SortDirection? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.PaginatedResultTicketListItemResponse {
        try await self.contract.v1.support.tickets.list(
            ElevenLabsContracts4.V1.Support.Tickets.Request.ListQuery(
                pageSize: pageSize,
                cursor: cursor,
                search: search,
                status: status,
                priority: priority,
                slaStatus: slaStatus,
                deadlineStatus: deadlineStatus,
                requesterUserId: requesterUserId,
                assigneeId: assigneeId,
                tagIds: tagIds,
                unassigned: unassigned,
                sortDirection: sortDirection
            )
        )
    }

    public func create(
        author: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Author,
        subject: String,
        requester: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Requester? = nil,
        description: String? = nil,
        priority: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Priority? = nil,
        deadlineAtUnixSecs: Int64? = nil,
        tagIds: [String]? = nil,
        assignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.Assignee? = nil,
        secondaryAssignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Create.SecondaryAssignee? = nil,
        subscribers: [ElevenLabs.TicketSubscriberRequest]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTicketResponse {
        try await self.contract.v1.support.tickets.create(
            ElevenLabsContracts4.V1.Support.Tickets.Request.Create(
                author: author,
                subject: subject,
                requester: requester,
                description: description,
                priority: priority,
                deadlineAtUnixSecs: deadlineAtUnixSecs,
                tagIds: tagIds,
                assignee: assignee,
                secondaryAssignee: secondaryAssignee,
                subscribers: subscribers
            )
        )
    }
}
