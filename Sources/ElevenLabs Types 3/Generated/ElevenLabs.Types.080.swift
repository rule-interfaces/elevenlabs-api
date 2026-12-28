import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LibraryVoiceResponseModel: Hashable, Sendable, JSON.Coded {
        public var publicOwnerId: String
        public var voiceId: String
        public var dateUnix: Int64
        public var name: String
        public var accent: String
        public var gender: String
        public var age: String
        public var descriptive: String
        public var useCase: String
        public var category: ElevenLabs.LibraryVoiceResponseModel.Category
        @Named("usage_character_count_1y")
        public var usageCharacterCount1Y: Int64
        @Named("usage_character_count_7d")
        public var usageCharacterCount7D: Int64
        @Named("play_api_usage_character_count_1y")
        public var playApiUsageCharacterCount1Y: Int64
        public var clonedByCount: Int64
        public var freeUsersAllowed: Bool
        public var liveModerationEnabled: Bool
        public var featured: Bool
        public var language: String?
        public var locale: String?
        public var description: String?
        public var previewUrl: String?
        public var rate: Double?
        public var fiatRate: Double?
        public var verifiedLanguages: [ElevenLabs.VerifiedVoiceLanguageResponseModel]?
        public var noticePeriod: Int64?
        public var instagramUsername: String?
        public var twitterUsername: String?
        public var youtubeUsername: String?
        public var tiktokUsername: String?
        public var imageUrl: String?
        public var isAddedByUser: Bool?
        public var isBookmarked: Bool?
        public var addBlockedReason: String?

        public init(
            publicOwnerId: String,
            voiceId: String,
            dateUnix: Int64,
            name: String,
            accent: String,
            gender: String,
            age: String,
            descriptive: String,
            useCase: String,
            category: ElevenLabs.LibraryVoiceResponseModel.Category,
            usageCharacterCount1Y: Int64,
            usageCharacterCount7D: Int64,
            playApiUsageCharacterCount1Y: Int64,
            clonedByCount: Int64,
            freeUsersAllowed: Bool,
            liveModerationEnabled: Bool,
            featured: Bool,
            language: String? = nil,
            locale: String? = nil,
            description: String? = nil,
            previewUrl: String? = nil,
            rate: Double? = nil,
            fiatRate: Double? = nil,
            verifiedLanguages: [ElevenLabs.VerifiedVoiceLanguageResponseModel]? = nil,
            noticePeriod: Int64? = nil,
            instagramUsername: String? = nil,
            twitterUsername: String? = nil,
            youtubeUsername: String? = nil,
            tiktokUsername: String? = nil,
            imageUrl: String? = nil,
            isAddedByUser: Bool? = nil,
            isBookmarked: Bool? = nil,
            addBlockedReason: String? = nil
        ) {
            self.publicOwnerId = publicOwnerId
            self.voiceId = voiceId
            self.dateUnix = dateUnix
            self.name = name
            self.accent = accent
            self.gender = gender
            self.age = age
            self.descriptive = descriptive
            self.useCase = useCase
            self.category = category
            self.usageCharacterCount1Y = usageCharacterCount1Y
            self.usageCharacterCount7D = usageCharacterCount7D
            self.playApiUsageCharacterCount1Y = playApiUsageCharacterCount1Y
            self.clonedByCount = clonedByCount
            self.freeUsersAllowed = freeUsersAllowed
            self.liveModerationEnabled = liveModerationEnabled
            self.featured = featured
            self.language = language
            self.locale = locale
            self.description = description
            self.previewUrl = previewUrl
            self.rate = rate
            self.fiatRate = fiatRate
            self.verifiedLanguages = verifiedLanguages
            self.noticePeriod = noticePeriod
            self.instagramUsername = instagramUsername
            self.twitterUsername = twitterUsername
            self.youtubeUsername = youtubeUsername
            self.tiktokUsername = tiktokUsername
            self.imageUrl = imageUrl
            self.isAddedByUser = isAddedByUser
            self.isBookmarked = isBookmarked
            self.addBlockedReason = addBlockedReason
        }
    }
}

extension ElevenLabs.LibraryVoiceResponseModel.Category {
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

extension ElevenLabs.LibraryVoiceResponseModel {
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
