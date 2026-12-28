public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Support {
    public struct Ticket: Sendable {
        package let contract: ElevenLabsContracts.API
        package let ticketId: String
    }
}

extension ElevenLabs.Path.V1.Support {
    public func ticket(_ ticketId: String) -> ElevenLabs.Path.V1.Support.Ticket { .init(contract: contract, ticketId: ticketId) }
}

extension ElevenLabs.Path.V1.Support.Ticket {
    public func messages(
        author: ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Author,
        body: String,
        visibility: ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Visibility,
        status: ElevenLabsContracts4.V1.Support.Tickets.Request.Messages.Status? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateTicketMessageResponse {
        try await self.contract.v1.support.tickets.messages(
            ticketId: self.ticketId,
            ElevenLabsContracts4.V1.Support.Tickets.Request.Messages(author: author, body: body, visibility: visibility, status: status)
        )
    }

    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetTicketResponse { try await self.contract.v1.support.tickets.get(ticketId: self.ticketId) }

    public func update(
        archived: Bool? = nil,
        subject: String? = nil,
        status: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Status? = nil,
        priority: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Priority? = nil,
        deadlineAtUnixSecs: Int64? = nil,
        tagIds: [String]? = nil,
        assignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.Assignee? = nil,
        secondaryAssignee: ElevenLabsContracts4.V1.Support.Tickets.Request.Update.SecondaryAssignee? = nil,
        subscribers: [ElevenLabs.TicketSubscriberRequest]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetTicketResponse {
        try await self.contract.v1.support.tickets.update(
            ticketId: self.ticketId,
            ElevenLabsContracts4.V1.Support.Tickets.Request.Update(
                archived: archived,
                subject: subject,
                status: status,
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
