public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenderedUserMemoryEntity: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: String
        public var isUser: Bool
        public var relations: [ElevenLabs.RenderedUserMemoryFact]
        public var facts: [ElevenLabs.RenderedUserMemoryFact]
        public var events: [ElevenLabs.RenderedUserMemoryFact]

        public init(
            id: String,
            name: String,
            type: String,
            isUser: Bool,
            relations: [ElevenLabs.RenderedUserMemoryFact],
            facts: [ElevenLabs.RenderedUserMemoryFact],
            events: [ElevenLabs.RenderedUserMemoryFact]
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.isUser = isUser
            self.relations = relations
            self.facts = facts
            self.events = events
        }
    }
}
