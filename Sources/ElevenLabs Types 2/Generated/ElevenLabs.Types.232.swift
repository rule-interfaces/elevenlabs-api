import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolAnnotations: Hashable, Sendable, JSON.Coded {
        public var title: String?
        @Named("readOnlyHint")
        public var readOnlyHint: Bool?
        @Named("destructiveHint")
        public var destructiveHint: Bool?
        @Named("idempotentHint")
        public var idempotentHint: Bool?
        @Named("openWorldHint")
        public var openWorldHint: Bool?

        public init(title: String? = nil, readOnlyHint: Bool? = nil, destructiveHint: Bool? = nil, idempotentHint: Bool? = nil, openWorldHint: Bool? = nil) {
            self.title = title
            self.readOnlyHint = readOnlyHint
            self.destructiveHint = destructiveHint
            self.idempotentHint = idempotentHint
            self.openWorldHint = openWorldHint
        }
    }
}
