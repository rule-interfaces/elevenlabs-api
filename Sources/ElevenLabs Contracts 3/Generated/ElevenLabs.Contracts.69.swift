public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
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
import JSON

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dubbing: Dubbing.Interface, Sendable {
        public protocol Interface {
            var project: ElevenLabsContracts3.V1.Dubbing.Project { get }
            var resource: ElevenLabsContracts3.V1.Dubbing.Resource { get }
            var audio: ElevenLabsContracts3.V1.Dubbing.Audio { get }
            var transcript: ElevenLabsContracts3.V1.Dubbing.Transcript { get }
            var transcripts: ElevenLabsContracts3.V1.Dubbing.Transcripts { get }
            func list(_ query: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingMetadataPageResponseModel
            func create(_ request: ElevenLabsContracts3.V1.Dubbing.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.DoDubbingResponseModel
            func get(dubbingId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingMetadataResponse
            func delete(dubbingId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteDubbingResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dubbing"
        HTTP.Query.form(ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.Dubbing.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/dubbing/project")
        "v1/dubbing"
        \.dubbingId
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/dubbing"
        \.dubbingId
    }
}

extension ElevenLabsContracts3.V1.Dubbing {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var dubbingStatus: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingStatus?
        public var dubbingStatuses: [ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingStatuses]?
        public var dubbingModels: [ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingModels]?
        public var targetLanguageCodes: [String]?
        public var creationSources: [ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.CreationSources]?
        public var filterByCreator: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.FilterByCreator?
        public var orderBy: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.OrderBy?
        public var orderDirection: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.OrderDirection?

        public init(
            cursor: String? = nil,
            pageSize: Int64? = nil,
            dubbingStatus: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingStatus? = nil,
            dubbingStatuses: [ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingStatuses]? = nil,
            dubbingModels: [ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingModels]? = nil,
            targetLanguageCodes: [String]? = nil,
            creationSources: [ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.CreationSources]? = nil,
            filterByCreator: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.FilterByCreator? = nil,
            orderBy: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.OrderBy? = nil,
            orderDirection: ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.OrderDirection? = nil
        ) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.dubbingStatus = dubbingStatus
            self.dubbingStatuses = dubbingStatuses
            self.dubbingModels = dubbingModels
            self.targetLanguageCodes = targetLanguageCodes
            self.creationSources = creationSources
            self.filterByCreator = filterByCreator
            self.orderBy = orderBy
            self.orderDirection = orderDirection
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File?
        public var csvFile: HTTP.Body.Multipart.File?
        public var foregroundAudioFile: HTTP.Body.Multipart.File?
        public var backgroundAudioFile: HTTP.Body.Multipart.File?
        public var name: String?
        public var sourceUrl: String?
        public var sourceLang: String?
        public var targetLang: String?
        public var targetAccent: String?
        public var numSpeakers: Int64?
        public var watermark: Bool?
        public var startTime: Int64?
        public var endTime: Int64?
        public var highestResolution: Bool?
        public var dropBackgroundAudio: Bool?
        public var useProfanityFilter: Bool?
        public var dubbingStudio: Bool?
        public var disableVoiceCloning: Bool?
        public var mode: ElevenLabsContracts3.V1.Dubbing.Request.Create.Values.Mode?
        public var csvFps: Double?

        public init(
            file: HTTP.Body.Multipart.File? = nil,
            csvFile: HTTP.Body.Multipart.File? = nil,
            foregroundAudioFile: HTTP.Body.Multipart.File? = nil,
            backgroundAudioFile: HTTP.Body.Multipart.File? = nil,
            name: String? = nil,
            sourceUrl: String? = nil,
            sourceLang: String? = nil,
            targetLang: String? = nil,
            targetAccent: String? = nil,
            numSpeakers: Int64? = nil,
            watermark: Bool? = nil,
            startTime: Int64? = nil,
            endTime: Int64? = nil,
            highestResolution: Bool? = nil,
            dropBackgroundAudio: Bool? = nil,
            useProfanityFilter: Bool? = nil,
            dubbingStudio: Bool? = nil,
            disableVoiceCloning: Bool? = nil,
            mode: ElevenLabsContracts3.V1.Dubbing.Request.Create.Values.Mode? = nil,
            csvFps: Double? = nil
        ) {
            self.file = file
            self.csvFile = csvFile
            self.foregroundAudioFile = foregroundAudioFile
            self.backgroundAudioFile = backgroundAudioFile
            self.name = name
            self.sourceUrl = sourceUrl
            self.sourceLang = sourceLang
            self.targetLang = targetLang
            self.targetAccent = targetAccent
            self.numSpeakers = numSpeakers
            self.watermark = watermark
            self.startTime = startTime
            self.endTime = endTime
            self.highestResolution = highestResolution
            self.dropBackgroundAudio = dropBackgroundAudio
            self.useProfanityFilter = useProfanityFilter
            self.dubbingStudio = dubbingStudio
            self.disableVoiceCloning = disableVoiceCloning
            self.mode = mode
            self.csvFps = csvFps
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingStatus {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingStatuses {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.DubbingModels {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.CreationSources {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.FilterByCreator {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery.OrderDirection {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery {
    public enum DubbingStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dubbing
        case dubbed
        case failed
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery {
    public enum DubbingStatuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case preparing
        case dubbing
        case dubbed
        case failed
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery {
    public enum DubbingModels: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dubbingV1 = "dubbing_v1"
        case dubbingV2 = "dubbing_v2"
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery {
    public enum CreationSources: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flowNode = "flow_node"
        case dubbingUi = "dubbing_ui"
        case dubbingApi = "dubbing_api"
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery {
    public enum FilterByCreator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case personal
        case others
        case all
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case name
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.ListQuery {
    public enum OrderDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case descending = "DESCENDING"
        case ascending = "ASCENDING"
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.Create.Values.Mode {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.Create.Values {
    public enum Mode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case automatic
        case manual
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            file: files["file"]?.first,
            csvFile: files["csv_file"]?.first,
            foregroundAudioFile: files["foreground_audio_file"]?.first,
            backgroundAudioFile: files["background_audio_file"]?.first,
            name: values.name,
            sourceUrl: values.sourceUrl,
            sourceLang: values.sourceLang,
            targetLang: values.targetLang,
            targetAccent: values.targetAccent,
            numSpeakers: values.numSpeakers,
            watermark: values.watermark,
            startTime: values.startTime,
            endTime: values.endTime,
            highestResolution: values.highestResolution,
            dropBackgroundAudio: values.dropBackgroundAudio,
            useProfanityFilter: values.useProfanityFilter,
            dubbingStudio: values.dubbingStudio,
            disableVoiceCloning: values.disableVoiceCloning,
            mode: values.mode,
            csvFps: values.csvFps
        )
    }

    public var values: Values {
        .init(
            name: name,
            sourceUrl: sourceUrl,
            sourceLang: sourceLang,
            targetLang: targetLang,
            targetAccent: targetAccent,
            numSpeakers: numSpeakers,
            watermark: watermark,
            startTime: startTime,
            endTime: endTime,
            highestResolution: highestResolution,
            dropBackgroundAudio: dropBackgroundAudio,
            useProfanityFilter: useProfanityFilter,
            dubbingStudio: dubbingStudio,
            disableVoiceCloning: disableVoiceCloning,
            mode: mode,
            csvFps: csvFps
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        parts["csv_file"] = csvFile.map { [$0] }
        parts["foreground_audio_file"] = foregroundAudioFile.map { [$0] }
        parts["background_audio_file"] = backgroundAudioFile.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var sourceUrl: String?
        public var sourceLang: String?
        public var targetLang: String?
        public var targetAccent: String?
        public var numSpeakers: Int64?
        public var watermark: Bool?
        public var startTime: Int64?
        public var endTime: Int64?
        public var highestResolution: Bool?
        public var dropBackgroundAudio: Bool?
        public var useProfanityFilter: Bool?
        public var dubbingStudio: Bool?
        public var disableVoiceCloning: Bool?
        public var mode: ElevenLabsContracts3.V1.Dubbing.Request.Create.Values.Mode?
        public var csvFps: Double?

        public init(
            name: String? = nil,
            sourceUrl: String? = nil,
            sourceLang: String? = nil,
            targetLang: String? = nil,
            targetAccent: String? = nil,
            numSpeakers: Int64? = nil,
            watermark: Bool? = nil,
            startTime: Int64? = nil,
            endTime: Int64? = nil,
            highestResolution: Bool? = nil,
            dropBackgroundAudio: Bool? = nil,
            useProfanityFilter: Bool? = nil,
            dubbingStudio: Bool? = nil,
            disableVoiceCloning: Bool? = nil,
            mode: ElevenLabsContracts3.V1.Dubbing.Request.Create.Values.Mode? = nil,
            csvFps: Double? = nil
        ) {
            self.name = name
            self.sourceUrl = sourceUrl
            self.sourceLang = sourceLang
            self.targetLang = targetLang
            self.targetAccent = targetAccent
            self.numSpeakers = numSpeakers
            self.watermark = watermark
            self.startTime = startTime
            self.endTime = endTime
            self.highestResolution = highestResolution
            self.dropBackgroundAudio = dropBackgroundAudio
            self.useProfanityFilter = useProfanityFilter
            self.dubbingStudio = dubbingStudio
            self.disableVoiceCloning = disableVoiceCloning
            self.mode = mode
            self.csvFps = csvFps
        }
    }
}
