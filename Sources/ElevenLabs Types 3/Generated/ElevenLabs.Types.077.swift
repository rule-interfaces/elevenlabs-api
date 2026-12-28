public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectPublishingReadResponseModel: Hashable, Sendable, JSON.Coded {
        public var readId: String
        public var createdAtUnix: Int64
        public var updatedAtUnix: Int64
        public var wordCount: Int64
        public var charCount: Int64
        public var chapters: [ElevenLabs.ReadMetadataChapterDBModel]
        public var title: String?
        public var author: String?
        public var description: String?
        public var articleImageUrl: String?
        public var language: String?
        public var locale: String?
        public var displayMode: ElevenLabs.DirectPublishingReadResponseModel.DisplayMode?
        public var genre: [ElevenLabs.DirectPublishingReadResponseModel.Genre]?
        public var fiction: String?
        public var contentType: String?
        public var originalFileType: String?
        public var targetAudience: ElevenLabs.DirectPublishingReadResponseModel.TargetAudience?
        public var matureContent: Bool?
        public var safesearchAdult: Bool?
        public var origin: String?
        public var publicationDate: String?
        public var isbn: String?
        public var ean: String?
        public var legalTerms: ElevenLabs.ReadLegalTerms?
        public var contentGuidelinesTerms: ElevenLabs.ReadLegalTerms?
        public var lastUpdatedFromProjectUnix: Int64?
        public var publishingProjectId: String?
        public var publishingState: String?
        public var publisherProfileId: String?
        public var qualityScore: Int64?
        public var publisher: String?
        public var copyright: String?
        public var subtitle: String?
        public var distributionTerritories: [String]?
        public var edition: String?
        public var contributors: [ElevenLabs.Contributor]?
        public var payoutType: ElevenLabs.DirectPublishingReadResponseModel.PayoutType?
        public var listPrice: Double?
        public var currency: String?
        public var originalAudioProjectExportId: String?
        public var originalAudioDocumentId: String?
        public var seriesId: String?
        public var volume: Int64?
        public var publishedAtUnix: Int64?
        public var readSlug: String?
        public var previewAudioObject: ElevenLabs.PreviewAudioDBModel?
        public var sampleConfig: ElevenLabs.SampleConfigDBModel?
        public var review: ElevenLabs.ReviewResponseModel?
        public var voiceId: String?
        public var canUseAssistant: Bool?
        public var isVoiceChangerOn: Bool?
        public var restrictedToUserEmailDomains: [String]?

        @inline(never)
        public init(
            readId: String,
            createdAtUnix: Int64,
            updatedAtUnix: Int64,
            wordCount: Int64,
            charCount: Int64,
            chapters: [ElevenLabs.ReadMetadataChapterDBModel],
            title: String? = nil,
            author: String? = nil,
            description: String? = nil,
            articleImageUrl: String? = nil,
            language: String? = nil,
            locale: String? = nil,
            displayMode: ElevenLabs.DirectPublishingReadResponseModel.DisplayMode? = nil,
            genre: [ElevenLabs.DirectPublishingReadResponseModel.Genre]? = nil,
            fiction: String? = nil,
            contentType: String? = nil,
            originalFileType: String? = nil,
            targetAudience: ElevenLabs.DirectPublishingReadResponseModel.TargetAudience? = nil,
            matureContent: Bool? = nil,
            safesearchAdult: Bool? = nil,
            origin: String? = nil,
            publicationDate: String? = nil,
            isbn: String? = nil,
            ean: String? = nil,
            legalTerms: ElevenLabs.ReadLegalTerms? = nil,
            contentGuidelinesTerms: ElevenLabs.ReadLegalTerms? = nil,
            lastUpdatedFromProjectUnix: Int64? = nil,
            publishingProjectId: String? = nil,
            publishingState: String? = nil,
            publisherProfileId: String? = nil,
            qualityScore: Int64? = nil,
            publisher: String? = nil,
            copyright: String? = nil,
            subtitle: String? = nil,
            distributionTerritories: [String]? = nil,
            edition: String? = nil,
            contributors: [ElevenLabs.Contributor]? = nil,
            payoutType: ElevenLabs.DirectPublishingReadResponseModel.PayoutType? = nil,
            listPrice: Double? = nil,
            currency: String? = nil,
            originalAudioProjectExportId: String? = nil,
            originalAudioDocumentId: String? = nil,
            seriesId: String? = nil,
            volume: Int64? = nil,
            publishedAtUnix: Int64? = nil,
            readSlug: String? = nil,
            previewAudioObject: ElevenLabs.PreviewAudioDBModel? = nil,
            sampleConfig: ElevenLabs.SampleConfigDBModel? = nil,
            review: ElevenLabs.ReviewResponseModel? = nil,
            voiceId: String? = nil,
            canUseAssistant: Bool? = nil,
            isVoiceChangerOn: Bool? = nil,
            restrictedToUserEmailDomains: [String]? = nil
        ) {
            self.readId = readId
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
            self.wordCount = wordCount
            self.charCount = charCount
            self.chapters = chapters
            self.title = title
            self.author = author
            self.description = description
            self.articleImageUrl = articleImageUrl
            self.language = language
            self.locale = locale
            self.displayMode = displayMode
            self.genre = genre
            self.fiction = fiction
            self.contentType = contentType
            self.originalFileType = originalFileType
            self.targetAudience = targetAudience
            self.matureContent = matureContent
            self.safesearchAdult = safesearchAdult
            self.origin = origin
            self.publicationDate = publicationDate
            self.isbn = isbn
            self.ean = ean
            self.legalTerms = legalTerms
            self.contentGuidelinesTerms = contentGuidelinesTerms
            self.lastUpdatedFromProjectUnix = lastUpdatedFromProjectUnix
            self.publishingProjectId = publishingProjectId
            self.publishingState = publishingState
            self.publisherProfileId = publisherProfileId
            self.qualityScore = qualityScore
            self.publisher = publisher
            self.copyright = copyright
            self.subtitle = subtitle
            self.distributionTerritories = distributionTerritories
            self.edition = edition
            self.contributors = contributors
            self.payoutType = payoutType
            self.listPrice = listPrice
            self.currency = currency
            self.originalAudioProjectExportId = originalAudioProjectExportId
            self.originalAudioDocumentId = originalAudioDocumentId
            self.seriesId = seriesId
            self.volume = volume
            self.publishedAtUnix = publishedAtUnix
            self.readSlug = readSlug
            self.previewAudioObject = previewAudioObject
            self.sampleConfig = sampleConfig
            self.review = review
            self.voiceId = voiceId
            self.canUseAssistant = canUseAssistant
            self.isVoiceChangerOn = isVoiceChangerOn
            self.restrictedToUserEmailDomains = restrictedToUserEmailDomains
        }
    }
}

extension ElevenLabs.DirectPublishingReadResponseModel.DisplayMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "audio-only": .audioOnly
            case "text-with-audio": .textWithAudio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .audioOnly: "audio-only"
        case .textWithAudio: "text-with-audio"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.DirectPublishingReadResponseModel.Genre {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Fantasy": .fantasy
            case "Romance": .romance
            case "Science Fiction": .scienceFiction
            case "Mystery and Thriller": .mysteryAndThriller
            case "Action and Adventure": .actionAndAdventure
            case "Dystopia": .dystopia
            case "Business and Economics": .businessAndEconomics
            case "Technology": .technology
            case "Christian & Inspirational": .christianInspirational
            case "Horror": .horror
            case "Biography and Memoir": .biographyAndMemoir
            case "Education and Learning": .educationAndLearning
            case "History": .history
            case "Children's Literature": .childrenSLiterature
            case "Young Adult": .youngAdult
            case "Fairy Tales and Folklore": .fairyTalesAndFolklore
            case "Fan Fiction": .fanFiction
            case "General Fiction": .generalFiction
            case "Health and Wellness": .healthAndWellness
            case "Historical Fiction": .historicalFiction
            case "Humor": .humor
            case "Literary Classics": .literaryClassics
            case "Philosophy": .philosophy
            case "Poetry": .poetry
            case "Politics and Government": .politicsAndGovernment
            case "Psychology": .psychology
            case "Science and Nature": .scienceAndNature
            case "Self-Help": .selfHelp
            case "Spirituality and Religion": .spiritualityAndReligion
            case "Travel": .travel
            case "True Crime": .trueCrime
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fantasy: "Fantasy"
        case .romance: "Romance"
        case .scienceFiction: "Science Fiction"
        case .mysteryAndThriller: "Mystery and Thriller"
        case .actionAndAdventure: "Action and Adventure"
        case .dystopia: "Dystopia"
        case .businessAndEconomics: "Business and Economics"
        case .technology: "Technology"
        case .christianInspirational: "Christian & Inspirational"
        case .horror: "Horror"
        case .biographyAndMemoir: "Biography and Memoir"
        case .educationAndLearning: "Education and Learning"
        case .history: "History"
        case .childrenSLiterature: "Children's Literature"
        case .youngAdult: "Young Adult"
        case .fairyTalesAndFolklore: "Fairy Tales and Folklore"
        case .fanFiction: "Fan Fiction"
        case .generalFiction: "General Fiction"
        case .healthAndWellness: "Health and Wellness"
        case .historicalFiction: "Historical Fiction"
        case .humor: "Humor"
        case .literaryClassics: "Literary Classics"
        case .philosophy: "Philosophy"
        case .poetry: "Poetry"
        case .politicsAndGovernment: "Politics and Government"
        case .psychology: "Psychology"
        case .scienceAndNature: "Science and Nature"
        case .selfHelp: "Self-Help"
        case .spiritualityAndReligion: "Spirituality and Religion"
        case .travel: "Travel"
        case .trueCrime: "True Crime"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension ElevenLabs.DirectPublishingReadResponseModel.TargetAudience {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "children": .children
            case "young adult": .youngAdult
            case "adult": .adult
            case "all ages": .allAges
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .children: "children"
        case .youngAdult: "young adult"
        case .adult: "adult"
        case .allAges: "all ages"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.DirectPublishingReadResponseModel.PayoutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "engagement_based": .engagementBased
            case "fixed_payout": .fixedPayout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .engagementBased: "engagement_based"
        case .fixedPayout: "fixed_payout"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.DirectPublishingReadResponseModel {
    public enum DisplayMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audioOnly
        case textWithAudio
        case other(String)
    }
}

extension ElevenLabs.DirectPublishingReadResponseModel {
    public enum Genre: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fantasy
        case romance
        case scienceFiction
        case mysteryAndThriller
        case actionAndAdventure
        case dystopia
        case businessAndEconomics
        case technology
        case christianInspirational
        case horror
        case biographyAndMemoir
        case educationAndLearning
        case history
        case childrenSLiterature
        case youngAdult
        case fairyTalesAndFolklore
        case fanFiction
        case generalFiction
        case healthAndWellness
        case historicalFiction
        case humor
        case literaryClassics
        case philosophy
        case poetry
        case politicsAndGovernment
        case psychology
        case scienceAndNature
        case selfHelp
        case spiritualityAndReligion
        case travel
        case trueCrime
        case other
        case otherValue(String)
    }
}

extension ElevenLabs.DirectPublishingReadResponseModel {
    public enum TargetAudience: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case children
        case youngAdult
        case adult
        case allAges
        case other(String)
    }
}

extension ElevenLabs.DirectPublishingReadResponseModel {
    public enum PayoutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case engagementBased
        case fixedPayout
        case other(String)
    }
}
