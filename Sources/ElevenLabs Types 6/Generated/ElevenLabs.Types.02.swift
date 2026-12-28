public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceResponseModel: Hashable, Sendable, JSON.Coded {
        public var voiceId: String
        public var name: String?
        public var samples: [ElevenLabs.SampleResponseModel]?
        public var category: ElevenLabs.VoiceResponseModel.Category?
        public var fineTuning: ElevenLabs.FineTuningResponseModel?
        public var labels: [String: String]?
        public var description: String?
        public var previewUrl: String?
        public var availableForTiers: [String]?
        public var settings: ElevenLabs.VoiceSettingsResponseModel?
        public var sharing: ElevenLabs.VoiceSharingResponseModel?
        public var highQualityBaseModelIds: [String]?
        public var verifiedLanguages: [ElevenLabs.VerifiedVoiceLanguageResponseModel]?
        public var collectionIds: [String]?
        public var safetyControl: ElevenLabs.VoiceResponseModel.SafetyControl?
        public var voiceVerification: ElevenLabs.VoiceVerificationResponseModel?
        public var permissionOnResource: String?
        public var isOwner: Bool?
        public var isLegacy: Bool?
        public var isMixed: Bool?
        public var favoritedAtUnix: Int64?
        public var createdAtUnix: Int64?
        public var isBookmarked: Bool?
        public var recordingQuality: ElevenLabs.VoiceResponseModel.RecordingQuality?
        public var labellingStatus: ElevenLabs.VoiceResponseModel.LabellingStatus?
        public var recordingQualityReason: String?

        @inline(never)
        public init(
            voiceId: String,
            name: String? = nil,
            samples: [ElevenLabs.SampleResponseModel]? = nil,
            category: ElevenLabs.VoiceResponseModel.Category? = nil,
            fineTuning: ElevenLabs.FineTuningResponseModel? = nil,
            labels: [String: String]? = nil,
            description: String? = nil,
            previewUrl: String? = nil,
            availableForTiers: [String]? = nil,
            settings: ElevenLabs.VoiceSettingsResponseModel? = nil,
            sharing: ElevenLabs.VoiceSharingResponseModel? = nil,
            highQualityBaseModelIds: [String]? = nil,
            verifiedLanguages: [ElevenLabs.VerifiedVoiceLanguageResponseModel]? = nil,
            collectionIds: [String]? = nil,
            safetyControl: ElevenLabs.VoiceResponseModel.SafetyControl? = nil,
            voiceVerification: ElevenLabs.VoiceVerificationResponseModel? = nil,
            permissionOnResource: String? = nil,
            isOwner: Bool? = nil,
            isLegacy: Bool? = nil,
            isMixed: Bool? = nil,
            favoritedAtUnix: Int64? = nil,
            createdAtUnix: Int64? = nil,
            isBookmarked: Bool? = nil,
            recordingQuality: ElevenLabs.VoiceResponseModel.RecordingQuality? = nil,
            labellingStatus: ElevenLabs.VoiceResponseModel.LabellingStatus? = nil,
            recordingQualityReason: String? = nil
        ) {
            self.voiceId = voiceId
            self.name = name
            self.samples = samples
            self.category = category
            self.fineTuning = fineTuning
            self.labels = labels
            self.description = description
            self.previewUrl = previewUrl
            self.availableForTiers = availableForTiers
            self.settings = settings
            self.sharing = sharing
            self.highQualityBaseModelIds = highQualityBaseModelIds
            self.verifiedLanguages = verifiedLanguages
            self.collectionIds = collectionIds
            self.safetyControl = safetyControl
            self.voiceVerification = voiceVerification
            self.permissionOnResource = permissionOnResource
            self.isOwner = isOwner
            self.isLegacy = isLegacy
            self.isMixed = isMixed
            self.favoritedAtUnix = favoritedAtUnix
            self.createdAtUnix = createdAtUnix
            self.isBookmarked = isBookmarked
            self.recordingQuality = recordingQuality
            self.labellingStatus = labellingStatus
            self.recordingQualityReason = recordingQualityReason
        }
    }
}

extension ElevenLabs.VoiceResponseModel.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generated": .generated
            case "cloned": .cloned
            case "premade": .premade
            case "professional": .professional
            case "famous": .famous
            case "high_quality": .highQuality
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generated: "generated"
        case .cloned: "cloned"
        case .premade: "premade"
        case .professional: "professional"
        case .famous: "famous"
        case .highQuality: "high_quality"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.VoiceResponseModel.SafetyControl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "BAN": .ban
            case "CAPTCHA": .captcha
            case "ENTERPRISE_BAN": .enterpriseBan
            case "ENTERPRISE_CAPTCHA": .enterpriseCaptcha
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .ban: "BAN"
        case .captcha: "CAPTCHA"
        case .enterpriseBan: "ENTERPRISE_BAN"
        case .enterpriseCaptcha: "ENTERPRISE_CAPTCHA"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.VoiceResponseModel.RecordingQuality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "studio": .studio
            case "good": .good
            case "ok": .ok
            case "poor": .poor
            case "bad": .bad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .studio: "studio"
        case .good: "good"
        case .ok: "ok"
        case .poor: "poor"
        case .bad: "bad"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.VoiceResponseModel.LabellingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_review": .inReview
            case "review_complete": .reviewComplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inReview: "in_review"
        case .reviewComplete: "review_complete"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.VoiceResponseModel {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generated
        case cloned
        case premade
        case professional
        case famous
        case highQuality
        case other(String)
    }
}

extension ElevenLabs.VoiceResponseModel {
    public enum SafetyControl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case ban
        case captcha
        case enterpriseBan
        case enterpriseCaptcha
        case other(String)
    }
}

extension ElevenLabs.VoiceResponseModel {
    public enum RecordingQuality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case studio
        case good
        case ok
        case poor
        case bad
        case other(String)
    }
}

extension ElevenLabs.VoiceResponseModel {
    public enum LabellingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inReview
        case reviewComplete
        case other(String)
    }
}
