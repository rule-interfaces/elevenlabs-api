public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketSLAPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var targets: [ElevenLabs.TicketSLAPolicyTargetOutput]
        public var archived: Bool
        public var createdAtUnixSecs: Int64
        public var updatedAtUnixSecs: Int64
        public var description: String?

        public init(id: String, name: String, targets: [ElevenLabs.TicketSLAPolicyTargetOutput], archived: Bool, createdAtUnixSecs: Int64, updatedAtUnixSecs: Int64, description: String? = nil) {
            self.id = id
            self.name = name
            self.targets = targets
            self.archived = archived
            self.createdAtUnixSecs = createdAtUnixSecs
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.description = description
        }
    }
}
