public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AudioNative: AudioNative.Interface, Sendable {
        public protocol Interface {
            var settings: ElevenLabsContracts3.V1.AudioNative.Settings { get }
            var content: ElevenLabsContracts3.V1.AudioNative.Content { get }
            func create(_ request: ElevenLabsContracts3.V1.AudioNative.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioNativeCreateProjectResponseModel
            func contentProjectId(
                projectId: String,
                _ request: ElevenLabsContracts3.V1.AudioNative.Request.ContentProjectId
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioNativeEditContentResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.AudioNative: HTTP.Interface {}

extension ElevenLabsContracts3.V1.AudioNative.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio-native"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.AudioNative.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.AudioNative.ContentProjectId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio-native"
        \.projectId
        "content"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.AudioNative.Request.ContentProjectId.self)
    }
}

extension ElevenLabsContracts3.V1.AudioNative {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.AudioNative.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var name: String
        public var file: HTTP.Body.Multipart.File?
        public var image: String?
        public var author: String?
        public var title: String?
        public var small: Bool?
        public var textColor: String?
        public var backgroundColor: String?
        public var sessionization: Int64?
        public var voiceId: String?
        public var modelId: String?
        public var autoConvert: Bool?
        public var applyTextNormalization: ElevenLabsContracts3.V1.AudioNative.Request.Create.Values.ApplyTextNormalization?
        public var pronunciationDictionaryLocators: [String]?

        public init(
            name: String,
            file: HTTP.Body.Multipart.File? = nil,
            image: String? = nil,
            author: String? = nil,
            title: String? = nil,
            small: Bool? = nil,
            textColor: String? = nil,
            backgroundColor: String? = nil,
            sessionization: Int64? = nil,
            voiceId: String? = nil,
            modelId: String? = nil,
            autoConvert: Bool? = nil,
            applyTextNormalization: ElevenLabsContracts3.V1.AudioNative.Request.Create.Values.ApplyTextNormalization? = nil,
            pronunciationDictionaryLocators: [String]? = nil
        ) {
            self.name = name
            self.file = file
            self.image = image
            self.author = author
            self.title = title
            self.small = small
            self.textColor = textColor
            self.backgroundColor = backgroundColor
            self.sessionization = sessionization
            self.voiceId = voiceId
            self.modelId = modelId
            self.autoConvert = autoConvert
            self.applyTextNormalization = applyTextNormalization
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
        }
    }
}

extension ElevenLabsContracts3.V1.AudioNative.Request {
    public struct ContentProjectId: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File?
        public var autoConvert: Bool?
        public var autoPublish: Bool?

        public init(file: HTTP.Body.Multipart.File? = nil, autoConvert: Bool? = nil, autoPublish: Bool? = nil) {
            self.file = file
            self.autoConvert = autoConvert
            self.autoPublish = autoPublish
        }
    }
}

extension ElevenLabsContracts3.V1.AudioNative.Request.Create.Values.ApplyTextNormalization {
    public var description: String { rawValue }
}

extension ElevenLabsContracts3.V1.AudioNative.Request.Create.Values {
    public enum ApplyTextNormalization: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case auto
        case on
        case off
        case applyEnglish = "apply_english"
    }
}

extension ElevenLabsContracts3.V1.AudioNative.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            name: values.name,
            file: files["file"]?.first,
            image: values.image,
            author: values.author,
            title: values.title,
            small: values.small,
            textColor: values.textColor,
            backgroundColor: values.backgroundColor,
            sessionization: values.sessionization,
            voiceId: values.voiceId,
            modelId: values.modelId,
            autoConvert: values.autoConvert,
            applyTextNormalization: values.applyTextNormalization,
            pronunciationDictionaryLocators: values.pronunciationDictionaryLocators
        )
    }

    public var values: Values {
        .init(
            name: name,
            image: image,
            author: author,
            title: title,
            small: small,
            textColor: textColor,
            backgroundColor: backgroundColor,
            sessionization: sessionization,
            voiceId: voiceId,
            modelId: modelId,
            autoConvert: autoConvert,
            applyTextNormalization: applyTextNormalization,
            pronunciationDictionaryLocators: pronunciationDictionaryLocators
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts3.V1.AudioNative.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String
        public var image: String?
        public var author: String?
        public var title: String?
        public var small: Bool?
        public var textColor: String?
        public var backgroundColor: String?
        public var sessionization: Int64?
        public var voiceId: String?
        public var modelId: String?
        public var autoConvert: Bool?
        public var applyTextNormalization: ElevenLabsContracts3.V1.AudioNative.Request.Create.Values.ApplyTextNormalization?
        public var pronunciationDictionaryLocators: [String]?

        public init(
            name: String,
            image: String? = nil,
            author: String? = nil,
            title: String? = nil,
            small: Bool? = nil,
            textColor: String? = nil,
            backgroundColor: String? = nil,
            sessionization: Int64? = nil,
            voiceId: String? = nil,
            modelId: String? = nil,
            autoConvert: Bool? = nil,
            applyTextNormalization: ElevenLabsContracts3.V1.AudioNative.Request.Create.Values.ApplyTextNormalization? = nil,
            pronunciationDictionaryLocators: [String]? = nil
        ) {
            self.name = name
            self.image = image
            self.author = author
            self.title = title
            self.small = small
            self.textColor = textColor
            self.backgroundColor = backgroundColor
            self.sessionization = sessionization
            self.voiceId = voiceId
            self.modelId = modelId
            self.autoConvert = autoConvert
            self.applyTextNormalization = applyTextNormalization
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
        }
    }
}

extension ElevenLabsContracts3.V1.AudioNative.Request.ContentProjectId {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(file: files["file"]?.first, autoConvert: values.autoConvert, autoPublish: values.autoPublish)
    }

    public var values: Values { .init(autoConvert: autoConvert, autoPublish: autoPublish) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts3.V1.AudioNative.Request.ContentProjectId {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var autoConvert: Bool?
        public var autoPublish: Bool?

        public init(autoConvert: Bool? = nil, autoPublish: Bool? = nil) {
            self.autoConvert = autoConvert
            self.autoPublish = autoPublish
        }
    }
}
