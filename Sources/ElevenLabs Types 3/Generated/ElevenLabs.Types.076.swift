public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StudioAgentSettingsModel: Hashable, Sendable, JSON.Coded {
        public var toolSettings: [String: ElevenLabs.StudioAgentToolSettingsModel]?

        public init(toolSettings: [String: ElevenLabs.StudioAgentToolSettingsModel]? = nil) {
            self.toolSettings = toolSettings
        }
    }
}
