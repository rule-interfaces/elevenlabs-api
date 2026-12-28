public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelResponseModel: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var name: String?
        public var canBeFinetuned: Bool?
        public var canDoTextToSpeech: Bool?
        public var canDoVoiceConversion: Bool?
        public var canUseStyle: Bool?
        public var canUseSpeakerBoost: Bool?
        public var servesProVoices: Bool?
        public var tokenCostFactor: Double?
        public var description: String?
        public var requiresAlphaAccess: Bool?
        public var maxCharactersRequestFreeUser: Int64?
        public var maxCharactersRequestSubscribedUser: Int64?
        public var maximumTextLengthPerRequest: Int64?
        public var languages: [ElevenLabs.LanguageResponseModel]?
        public var modelRates: ElevenLabs.ModelRatesResponseModel?
        public var concurrencyGroup: String?

        public init(
            modelId: String,
            name: String? = nil,
            canBeFinetuned: Bool? = nil,
            canDoTextToSpeech: Bool? = nil,
            canDoVoiceConversion: Bool? = nil,
            canUseStyle: Bool? = nil,
            canUseSpeakerBoost: Bool? = nil,
            servesProVoices: Bool? = nil,
            tokenCostFactor: Double? = nil,
            description: String? = nil,
            requiresAlphaAccess: Bool? = nil,
            maxCharactersRequestFreeUser: Int64? = nil,
            maxCharactersRequestSubscribedUser: Int64? = nil,
            maximumTextLengthPerRequest: Int64? = nil,
            languages: [ElevenLabs.LanguageResponseModel]? = nil,
            modelRates: ElevenLabs.ModelRatesResponseModel? = nil,
            concurrencyGroup: String? = nil
        ) {
            self.modelId = modelId
            self.name = name
            self.canBeFinetuned = canBeFinetuned
            self.canDoTextToSpeech = canDoTextToSpeech
            self.canDoVoiceConversion = canDoVoiceConversion
            self.canUseStyle = canUseStyle
            self.canUseSpeakerBoost = canUseSpeakerBoost
            self.servesProVoices = servesProVoices
            self.tokenCostFactor = tokenCostFactor
            self.description = description
            self.requiresAlphaAccess = requiresAlphaAccess
            self.maxCharactersRequestFreeUser = maxCharactersRequestFreeUser
            self.maxCharactersRequestSubscribedUser = maxCharactersRequestSubscribedUser
            self.maximumTextLengthPerRequest = maximumTextLengthPerRequest
            self.languages = languages
            self.modelRates = modelRates
            self.concurrencyGroup = concurrencyGroup
        }
    }
}
