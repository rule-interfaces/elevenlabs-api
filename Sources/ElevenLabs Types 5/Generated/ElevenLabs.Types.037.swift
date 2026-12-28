public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMListResponseModel: Hashable, Sendable, JSON.Coded {
        public var llms: [ElevenLabs.LLMInfoModel]
        public var defaultDeprecationConfig: ElevenLabs.LLMDeprecationConfigModel

        public init(llms: [ElevenLabs.LLMInfoModel], defaultDeprecationConfig: ElevenLabs.LLMDeprecationConfigModel) {
            self.llms = llms
            self.defaultDeprecationConfig = defaultDeprecationConfig
        }
    }
}
