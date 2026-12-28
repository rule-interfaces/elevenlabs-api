public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StudioAgentToolSettingsModel: Hashable, Sendable, JSON.Coded {
        public var skipConfirmation: Bool?

        public init(skipConfirmation: Bool? = nil) {
            self.skipConfirmation = skipConfirmation
        }
    }
}
