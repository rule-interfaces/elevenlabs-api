import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tool: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("inputSchema")
        public var inputSchema: JSON
        public var title: String?
        public var description: String?
        public var execution: ElevenLabs.ToolExecution?
        @Named("outputSchema")
        public var outputSchema: JSON?
        public var icons: [ElevenLabs.Icon]?
        public var annotations: ElevenLabs.ToolAnnotations?
        @Named("_meta")
        public var meta: JSON?

        public init(
            name: String,
            inputSchema: JSON,
            title: String? = nil,
            description: String? = nil,
            execution: ElevenLabs.ToolExecution? = nil,
            outputSchema: JSON? = nil,
            icons: [ElevenLabs.Icon]? = nil,
            annotations: ElevenLabs.ToolAnnotations? = nil,
            meta: JSON? = nil
        ) {
            self.name = name
            self.inputSchema = inputSchema
            self.title = title
            self.description = description
            self.execution = execution
            self.outputSchema = outputSchema
            self.icons = icons
            self.annotations = annotations
            self.meta = meta
        }
    }
}
