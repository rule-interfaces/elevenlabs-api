public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceSharingResponseModel: Hashable, Sendable, JSON.Coded {
        public var status: ElevenLabs.VoiceSharingResponseModel.Status?
        public var historyItemSampleId: String?
        public var dateUnix: Int64?
        public var whitelistedEmails: [String]?
        public var publicOwnerId: String?
        public var originalVoiceId: String?
        public var financialRewardsEnabled: Bool?
        public var freeUsersAllowed: Bool?
        public var liveModerationEnabled: Bool?
        public var rate: Double?
        public var fiatRate: Double?
        public var noticePeriod: Int64?
        public var disableAtUnix: Int64?
        public var voiceMixingAllowed: Bool?
        public var featured: Bool?
        public var category: ElevenLabs.VoiceSharingResponseModel.Category?
        public var readerAppEnabled: Bool?
        public var imageUrl: String?
        public var banReason: String?
        public var likedByCount: Int64?
        public var clonedByCount: Int64?
        public var name: String?
        public var description: String?
        public var labels: [String: String]?
        public var reviewStatus: ElevenLabs.VoiceSharingResponseModel.ReviewStatus?
        public var reviewMessage: String?
        public var enabledInLibrary: Bool?
        public var instagramUsername: String?
        public var twitterUsername: String?
        public var youtubeUsername: String?
        public var tiktokUsername: String?
        public var moderationCheck: ElevenLabs.VoiceSharingModerationCheckResponseModel?
        public var readerRestrictedOn: [ElevenLabs.ReaderResourceResponseModel]?

        public init(
            status: ElevenLabs.VoiceSharingResponseModel.Status? = nil,
            historyItemSampleId: String? = nil,
            dateUnix: Int64? = nil,
            whitelistedEmails: [String]? = nil,
            publicOwnerId: String? = nil,
            originalVoiceId: String? = nil,
            financialRewardsEnabled: Bool? = nil,
            freeUsersAllowed: Bool? = nil,
            liveModerationEnabled: Bool? = nil,
            rate: Double? = nil,
            fiatRate: Double? = nil,
            noticePeriod: Int64? = nil,
            disableAtUnix: Int64? = nil,
            voiceMixingAllowed: Bool? = nil,
            featured: Bool? = nil,
            category: ElevenLabs.VoiceSharingResponseModel.Category? = nil,
            readerAppEnabled: Bool? = nil,
            imageUrl: String? = nil,
            banReason: String? = nil,
            likedByCount: Int64? = nil,
            clonedByCount: Int64? = nil,
            name: String? = nil,
            description: String? = nil,
            labels: [String: String]? = nil,
            reviewStatus: ElevenLabs.VoiceSharingResponseModel.ReviewStatus? = nil,
            reviewMessage: String? = nil,
            enabledInLibrary: Bool? = nil,
            instagramUsername: String? = nil,
            twitterUsername: String? = nil,
            youtubeUsername: String? = nil,
            tiktokUsername: String? = nil,
            moderationCheck: ElevenLabs.VoiceSharingModerationCheckResponseModel? = nil,
            readerRestrictedOn: [ElevenLabs.ReaderResourceResponseModel]? = nil
        ) {
            self.status = status
            self.historyItemSampleId = historyItemSampleId
            self.dateUnix = dateUnix
            self.whitelistedEmails = whitelistedEmails
            self.publicOwnerId = publicOwnerId
            self.originalVoiceId = originalVoiceId
            self.financialRewardsEnabled = financialRewardsEnabled
            self.freeUsersAllowed = freeUsersAllowed
            self.liveModerationEnabled = liveModerationEnabled
            self.rate = rate
            self.fiatRate = fiatRate
            self.noticePeriod = noticePeriod
            self.disableAtUnix = disableAtUnix
            self.voiceMixingAllowed = voiceMixingAllowed
            self.featured = featured
            self.category = category
            self.readerAppEnabled = readerAppEnabled
            self.imageUrl = imageUrl
            self.banReason = banReason
            self.likedByCount = likedByCount
            self.clonedByCount = clonedByCount
            self.name = name
            self.description = description
            self.labels = labels
            self.reviewStatus = reviewStatus
            self.reviewMessage = reviewMessage
            self.enabledInLibrary = enabledInLibrary
            self.instagramUsername = instagramUsername
            self.twitterUsername = twitterUsername
            self.youtubeUsername = youtubeUsername
            self.tiktokUsername = tiktokUsername
            self.moderationCheck = moderationCheck
            self.readerRestrictedOn = readerRestrictedOn
        }
    }
}

extension ElevenLabs.VoiceSharingResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            case "copied": .copied
            case "copied_disabled": .copiedDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .copied: "copied"
        case .copiedDisabled: "copied_disabled"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.VoiceSharingResponseModel.Category {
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

extension ElevenLabs.VoiceSharingResponseModel.ReviewStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_requested": .notRequested
            case "pending": .pending
            case "declined": .declined
            case "declined_resubmittable": .declinedResubmittable
            case "allowed": .allowed
            case "allowed_with_changes": .allowedWithChanges
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRequested: "not_requested"
        case .pending: "pending"
        case .declined: "declined"
        case .declinedResubmittable: "declined_resubmittable"
        case .allowed: "allowed"
        case .allowedWithChanges: "allowed_with_changes"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.VoiceSharingResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case copied
        case copiedDisabled
        case other(String)
    }
}

extension ElevenLabs.VoiceSharingResponseModel {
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

extension ElevenLabs.VoiceSharingResponseModel {
    public enum ReviewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRequested
        case pending
        case declined
        case declinedResubmittable
        case allowed
        case allowedWithChanges
        case other(String)
    }
}
