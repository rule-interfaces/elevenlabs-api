public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceSharingModerationCheckResponseModel: Hashable, Sendable, JSON.Coded {
        public var dateCheckedUnix: Int64?
        public var nameValue: String?
        public var nameCheck: Bool?
        public var descriptionValue: String?
        public var descriptionCheck: Bool?
        public var sampleIds: [String]?
        public var sampleChecks: [Double]?
        public var captchaIds: [String]?
        public var captchaChecks: [Double]?

        public init(
            dateCheckedUnix: Int64? = nil,
            nameValue: String? = nil,
            nameCheck: Bool? = nil,
            descriptionValue: String? = nil,
            descriptionCheck: Bool? = nil,
            sampleIds: [String]? = nil,
            sampleChecks: [Double]? = nil,
            captchaIds: [String]? = nil,
            captchaChecks: [Double]? = nil
        ) {
            self.dateCheckedUnix = dateCheckedUnix
            self.nameValue = nameValue
            self.nameCheck = nameCheck
            self.descriptionValue = descriptionValue
            self.descriptionCheck = descriptionCheck
            self.sampleIds = sampleIds
            self.sampleChecks = sampleChecks
            self.captchaIds = captchaIds
            self.captchaChecks = captchaChecks
        }
    }
}
