public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Studio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var chapters: ElevenLabsContracts3.V1.Studio.Projects.Chapters { get }
            var snapshots: ElevenLabsContracts3.V1.Studio.Projects.Snapshots { get }
            var mutedTracks: ElevenLabsContracts3.V1.Studio.Projects.MutedTracks { get }
            func pronunciationDictionaries(
                projectId: String,
                _ request: ElevenLabsContracts3.V1.Studio.Projects.Request.PronunciationDictionaries
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreatePronunciationDictionaryResponseModel
            func list() async throws(ElevenLabs.Failure) -> ElevenLabs.GetProjectsResponseModel
            func create(_ request: ElevenLabsContracts3.V1.Studio.Projects.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddProjectResponseModel
            func get(projectId: String, _ query: ElevenLabsContracts3.V1.Studio.Projects.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ProjectExtendedResponseModel
            func update(projectId: String, _ request: ElevenLabsContracts3.V1.Studio.Projects.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.EditProjectResponseModel
            func delete(projectId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteProjectResponseModel
            func content(projectId: String, _ request: ElevenLabsContracts3.V1.Studio.Projects.Request.Content) async throws(ElevenLabs.Failure) -> ElevenLabs.EditProjectResponseModel
            func convert(projectId: String, _ query: ElevenLabsContracts3.V1.Studio.Projects.Request.ConvertQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ConvertProjectResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Studio.Projects.PronunciationDictionaries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/projects"
        \.projectId
        "pronunciation-dictionaries"
        HTTP.Body.json(ElevenLabsContracts3.V1.Studio.Projects.Request.PronunciationDictionaries.self)
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/studio/projects"
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/projects"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.Studio.Projects.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/studio/projects"
        \.projectId
        HTTP.Query.form(ElevenLabsContracts3.V1.Studio.Projects.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/projects"
        \.projectId
        HTTP.Body.json(ElevenLabsContracts3.V1.Studio.Projects.Request.Update.self)
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/studio/projects"
        \.projectId
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Content: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/projects"
        \.projectId
        "content"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.Studio.Projects.Request.Content.self)
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Convert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/projects"
        \.projectId
        "convert"
        HTTP.Query.form(ElevenLabsContracts3.V1.Studio.Projects.Request.ConvertQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PronunciationDictionaries: Hashable, Sendable, JSON.Coded {
        public var pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorDBModel]
        public var invalidateAffectedText: Bool?

        public init(pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorDBModel], invalidateAffectedText: Bool? = nil) {
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
            self.invalidateAffectedText = invalidateAffectedText
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var name: String
        public var fromDocument: HTTP.Body.Multipart.File?
        public var defaultTitleVoiceId: String?
        public var defaultParagraphVoiceId: String?
        public var defaultModelId: String?
        public var fromUrl: String?
        public var fromContentJson: String?
        public var qualityPreset: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.QualityPreset?
        public var title: String?
        public var author: String?
        public var description: String?
        public var genres: [String]?
        public var targetAudience: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.TargetAudience?
        public var language: String?
        public var contentType: String?
        public var originalPublicationDate: String?
        public var matureContent: Bool?
        public var isbnNumber: String?
        public var acxVolumeNormalization: Bool?
        public var volumeNormalization: Bool?
        public var pronunciationDictionaryLocators: [String]?
        public var callbackUrl: String?
        public var fiction: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.Fiction?
        public var applyTextNormalization: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.ApplyTextNormalization?
        public var autoConvert: Bool?
        public var autoAssignVoices: Bool?
        public var sourceType: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.SourceType?
        public var voiceSettings: [String]?
        public var createPublishingRead: Bool?

        public init(
            name: String,
            fromDocument: HTTP.Body.Multipart.File? = nil,
            defaultTitleVoiceId: String? = nil,
            defaultParagraphVoiceId: String? = nil,
            defaultModelId: String? = nil,
            fromUrl: String? = nil,
            fromContentJson: String? = nil,
            qualityPreset: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.QualityPreset? = nil,
            title: String? = nil,
            author: String? = nil,
            description: String? = nil,
            genres: [String]? = nil,
            targetAudience: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.TargetAudience? = nil,
            language: String? = nil,
            contentType: String? = nil,
            originalPublicationDate: String? = nil,
            matureContent: Bool? = nil,
            isbnNumber: String? = nil,
            acxVolumeNormalization: Bool? = nil,
            volumeNormalization: Bool? = nil,
            pronunciationDictionaryLocators: [String]? = nil,
            callbackUrl: String? = nil,
            fiction: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.Fiction? = nil,
            applyTextNormalization: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.ApplyTextNormalization? = nil,
            autoConvert: Bool? = nil,
            autoAssignVoices: Bool? = nil,
            sourceType: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.SourceType? = nil,
            voiceSettings: [String]? = nil,
            createPublishingRead: Bool? = nil
        ) {
            self.name = name
            self.fromDocument = fromDocument
            self.defaultTitleVoiceId = defaultTitleVoiceId
            self.defaultParagraphVoiceId = defaultParagraphVoiceId
            self.defaultModelId = defaultModelId
            self.fromUrl = fromUrl
            self.fromContentJson = fromContentJson
            self.qualityPreset = qualityPreset
            self.title = title
            self.author = author
            self.description = description
            self.genres = genres
            self.targetAudience = targetAudience
            self.language = language
            self.contentType = contentType
            self.originalPublicationDate = originalPublicationDate
            self.matureContent = matureContent
            self.isbnNumber = isbnNumber
            self.acxVolumeNormalization = acxVolumeNormalization
            self.volumeNormalization = volumeNormalization
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
            self.callbackUrl = callbackUrl
            self.fiction = fiction
            self.applyTextNormalization = applyTextNormalization
            self.autoConvert = autoConvert
            self.autoAssignVoices = autoAssignVoices
            self.sourceType = sourceType
            self.voiceSettings = voiceSettings
            self.createPublishingRead = createPublishingRead
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var shareId: String?

        public init(shareId: String? = nil) {
            self.shareId = shareId
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var defaultTitleVoiceId: String
        public var defaultParagraphVoiceId: String
        public var title: String?
        public var author: String?
        public var isbnNumber: String?
        public var volumeNormalization: Bool?

        public init(
            name: String,
            defaultTitleVoiceId: String,
            defaultParagraphVoiceId: String,
            title: String? = nil,
            author: String? = nil,
            isbnNumber: String? = nil,
            volumeNormalization: Bool? = nil
        ) {
            self.name = name
            self.defaultTitleVoiceId = defaultTitleVoiceId
            self.defaultParagraphVoiceId = defaultParagraphVoiceId
            self.title = title
            self.author = author
            self.isbnNumber = isbnNumber
            self.volumeNormalization = volumeNormalization
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request {
    public struct Content: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var fromDocument: HTTP.Body.Multipart.File?
        public var fromUrl: String?
        public var fromContentJson: String?
        public var autoConvert: Bool?

        public init(fromDocument: HTTP.Body.Multipart.File? = nil, fromUrl: String? = nil, fromContentJson: String? = nil, autoConvert: Bool? = nil) {
            self.fromDocument = fromDocument
            self.fromUrl = fromUrl
            self.fromContentJson = fromContentJson
            self.autoConvert = autoConvert
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ConvertQuery: Hashable, Sendable, Form.Coded {
        public var regenerateOutdated: Bool?

        public init(regenerateOutdated: Bool? = nil) {
            self.regenerateOutdated = regenerateOutdated
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.QualityPreset {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.TargetAudience {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.Fiction {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.ApplyTextNormalization {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.SourceType {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values {
    public enum QualityPreset: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case standard
        case high
        case ultra
        case ultraLossless = "ultra_lossless"
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values {
    public enum TargetAudience: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case children
        case youngAdult = "young adult"
        case adult
        case allAges = "all ages"
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values {
    public enum Fiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fiction
        case nonFiction = "non-fiction"
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values {
    public enum ApplyTextNormalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case on
        case off
        case applyEnglish = "apply_english"
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values {
    public enum SourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case blank
        case book
        case article
        case genfm
        case video
        case screenplay
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            name: values.name,
            fromDocument: files["from_document"]?.first,
            defaultTitleVoiceId: values.defaultTitleVoiceId,
            defaultParagraphVoiceId: values.defaultParagraphVoiceId,
            defaultModelId: values.defaultModelId,
            fromUrl: values.fromUrl,
            fromContentJson: values.fromContentJson,
            qualityPreset: values.qualityPreset,
            title: values.title,
            author: values.author,
            description: values.description,
            genres: values.genres,
            targetAudience: values.targetAudience,
            language: values.language,
            contentType: values.contentType,
            originalPublicationDate: values.originalPublicationDate,
            matureContent: values.matureContent,
            isbnNumber: values.isbnNumber,
            acxVolumeNormalization: values.acxVolumeNormalization,
            volumeNormalization: values.volumeNormalization,
            pronunciationDictionaryLocators: values.pronunciationDictionaryLocators,
            callbackUrl: values.callbackUrl,
            fiction: values.fiction,
            applyTextNormalization: values.applyTextNormalization,
            autoConvert: values.autoConvert,
            autoAssignVoices: values.autoAssignVoices,
            sourceType: values.sourceType,
            voiceSettings: values.voiceSettings,
            createPublishingRead: values.createPublishingRead
        )
    }

    public var values: Values {
        .init(
            name: name,
            defaultTitleVoiceId: defaultTitleVoiceId,
            defaultParagraphVoiceId: defaultParagraphVoiceId,
            defaultModelId: defaultModelId,
            fromUrl: fromUrl,
            fromContentJson: fromContentJson,
            qualityPreset: qualityPreset,
            title: title,
            author: author,
            description: description,
            genres: genres,
            targetAudience: targetAudience,
            language: language,
            contentType: contentType,
            originalPublicationDate: originalPublicationDate,
            matureContent: matureContent,
            isbnNumber: isbnNumber,
            acxVolumeNormalization: acxVolumeNormalization,
            volumeNormalization: volumeNormalization,
            pronunciationDictionaryLocators: pronunciationDictionaryLocators,
            callbackUrl: callbackUrl,
            fiction: fiction,
            applyTextNormalization: applyTextNormalization,
            autoConvert: autoConvert,
            autoAssignVoices: autoAssignVoices,
            sourceType: sourceType,
            voiceSettings: voiceSettings,
            createPublishingRead: createPublishingRead
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["from_document"] = fromDocument.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String
        public var defaultTitleVoiceId: String?
        public var defaultParagraphVoiceId: String?
        public var defaultModelId: String?
        public var fromUrl: String?
        public var fromContentJson: String?
        public var qualityPreset: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.QualityPreset?
        public var title: String?
        public var author: String?
        public var description: String?
        public var genres: [String]?
        public var targetAudience: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.TargetAudience?
        public var language: String?
        public var contentType: String?
        public var originalPublicationDate: String?
        public var matureContent: Bool?
        public var isbnNumber: String?
        public var acxVolumeNormalization: Bool?
        public var volumeNormalization: Bool?
        public var pronunciationDictionaryLocators: [String]?
        public var callbackUrl: String?
        public var fiction: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.Fiction?
        public var applyTextNormalization: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.ApplyTextNormalization?
        public var autoConvert: Bool?
        public var autoAssignVoices: Bool?
        public var sourceType: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.SourceType?
        public var voiceSettings: [String]?
        public var createPublishingRead: Bool?

        public init(
            name: String,
            defaultTitleVoiceId: String? = nil,
            defaultParagraphVoiceId: String? = nil,
            defaultModelId: String? = nil,
            fromUrl: String? = nil,
            fromContentJson: String? = nil,
            qualityPreset: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.QualityPreset? = nil,
            title: String? = nil,
            author: String? = nil,
            description: String? = nil,
            genres: [String]? = nil,
            targetAudience: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.TargetAudience? = nil,
            language: String? = nil,
            contentType: String? = nil,
            originalPublicationDate: String? = nil,
            matureContent: Bool? = nil,
            isbnNumber: String? = nil,
            acxVolumeNormalization: Bool? = nil,
            volumeNormalization: Bool? = nil,
            pronunciationDictionaryLocators: [String]? = nil,
            callbackUrl: String? = nil,
            fiction: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.Fiction? = nil,
            applyTextNormalization: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.ApplyTextNormalization? = nil,
            autoConvert: Bool? = nil,
            autoAssignVoices: Bool? = nil,
            sourceType: ElevenLabsContracts3.V1.Studio.Projects.Request.Create.Values.SourceType? = nil,
            voiceSettings: [String]? = nil,
            createPublishingRead: Bool? = nil
        ) {
            self.name = name
            self.defaultTitleVoiceId = defaultTitleVoiceId
            self.defaultParagraphVoiceId = defaultParagraphVoiceId
            self.defaultModelId = defaultModelId
            self.fromUrl = fromUrl
            self.fromContentJson = fromContentJson
            self.qualityPreset = qualityPreset
            self.title = title
            self.author = author
            self.description = description
            self.genres = genres
            self.targetAudience = targetAudience
            self.language = language
            self.contentType = contentType
            self.originalPublicationDate = originalPublicationDate
            self.matureContent = matureContent
            self.isbnNumber = isbnNumber
            self.acxVolumeNormalization = acxVolumeNormalization
            self.volumeNormalization = volumeNormalization
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
            self.callbackUrl = callbackUrl
            self.fiction = fiction
            self.applyTextNormalization = applyTextNormalization
            self.autoConvert = autoConvert
            self.autoAssignVoices = autoAssignVoices
            self.sourceType = sourceType
            self.voiceSettings = voiceSettings
            self.createPublishingRead = createPublishingRead
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Content {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(fromDocument: files["from_document"]?.first, fromUrl: values.fromUrl, fromContentJson: values.fromContentJson, autoConvert: values.autoConvert)
    }

    public var values: Values { .init(fromUrl: fromUrl, fromContentJson: fromContentJson, autoConvert: autoConvert) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["from_document"] = fromDocument.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts3.V1.Studio.Projects.Request.Content {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var fromUrl: String?
        public var fromContentJson: String?
        public var autoConvert: Bool?

        public init(fromUrl: String? = nil, fromContentJson: String? = nil, autoConvert: Bool? = nil) {
            self.fromUrl = fromUrl
            self.fromContentJson = fromContentJson
            self.autoConvert = autoConvert
        }
    }
}
