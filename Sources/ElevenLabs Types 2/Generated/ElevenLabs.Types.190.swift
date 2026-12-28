public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewResponseModel: Hashable, Sendable, JSON.Coded {
        public var reviewStatus: ElevenLabs.ReviewResponseModel.ReviewStatus
        public var reviewedAtUnix: Int64
        public var reviewedBy: String?
        public var rejectReasons: [ElevenLabs.ReviewResponseModel.RejectReasons]?
        public var scoresBreakdown: [String: Int64]?
        public var rejectedDetails: String?
        public var explanation: String?

        public init(
            reviewStatus: ElevenLabs.ReviewResponseModel.ReviewStatus,
            reviewedAtUnix: Int64,
            reviewedBy: String? = nil,
            rejectReasons: [ElevenLabs.ReviewResponseModel.RejectReasons]? = nil,
            scoresBreakdown: [String: Int64]? = nil,
            rejectedDetails: String? = nil,
            explanation: String? = nil
        ) {
            self.reviewStatus = reviewStatus
            self.reviewedAtUnix = reviewedAtUnix
            self.reviewedBy = reviewedBy
            self.rejectReasons = rejectReasons
            self.scoresBreakdown = scoresBreakdown
            self.rejectedDetails = rejectedDetails
            self.explanation = explanation
        }
    }
}

extension ElevenLabs.ReviewResponseModel.ReviewStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "edits_required": .editsRequired
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .editsRequired: "edits_required"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReviewResponseModel.RejectReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lacks_structure": .lacksStructure
            case "doesnt_open": .doesntOpen
            case "not_literary_work": .notLiteraryWork
            case "language_not_supported": .languageNotSupported
            case "too_short": .tooShort
            case "duplicate": .duplicate
            case "promotional": .promotional
            case "formatting_issues": .formattingIssues
            case "low_quality": .lowQuality
            case "metadata_incomplete": .metadataIncomplete
            case "metadata_inaccurate": .metadataInaccurate
            case "typos": .typos
            case "review_error": .reviewError
            case "spam": .spam
            case "legal_violation": .legalViolation
            case "content_policy": .contentPolicy
            case "public_domain": .publicDomain
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lacksStructure: "lacks_structure"
        case .doesntOpen: "doesnt_open"
        case .notLiteraryWork: "not_literary_work"
        case .languageNotSupported: "language_not_supported"
        case .tooShort: "too_short"
        case .duplicate: "duplicate"
        case .promotional: "promotional"
        case .formattingIssues: "formatting_issues"
        case .lowQuality: "low_quality"
        case .metadataIncomplete: "metadata_incomplete"
        case .metadataInaccurate: "metadata_inaccurate"
        case .typos: "typos"
        case .reviewError: "review_error"
        case .spam: "spam"
        case .legalViolation: "legal_violation"
        case .contentPolicy: "content_policy"
        case .publicDomain: "public_domain"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension ElevenLabs.ReviewResponseModel {
    public enum ReviewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case editsRequired
        case rejected
        case other(String)
    }
}

extension ElevenLabs.ReviewResponseModel {
    public enum RejectReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lacksStructure
        case doesntOpen
        case notLiteraryWork
        case languageNotSupported
        case tooShort
        case duplicate
        case promotional
        case formattingIssues
        case lowQuality
        case metadataIncomplete
        case metadataInaccurate
        case typos
        case reviewError
        case spam
        case legalViolation
        case contentPolicy
        case publicDomain
        case other
        case otherValue(String)
    }
}
