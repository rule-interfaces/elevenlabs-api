public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketTagResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var archived: Bool

        public init(id: String, name: String, archived: Bool) {
            self.id = id
            self.name = name
            self.archived = archived
        }
    }
}
