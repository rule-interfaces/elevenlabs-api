import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_3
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

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lipsync: Lipsync.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.Lipsync.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.LipsyncResponse
            func get(lipsyncId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.LipsyncResponse
            func delete(lipsyncId: String) async throws(ElevenLabs.Failure)
        }
    }
}

extension ElevenLabsContracts4.V1.Lipsync: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Lipsync.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/lipsync"
        HTTP.Body.multipart(ElevenLabsContracts4.V1.Lipsync.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Lipsync.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/lipsync"
        \.lipsyncId
    }
}

extension ElevenLabsContracts4.V1.Lipsync.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/lipsync"
        \.lipsyncId
    }
}

extension ElevenLabsContracts4.V1.Lipsync {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Lipsync.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var videoFile: HTTP.Body.Multipart.File?
        public var audioFile: HTTP.Body.Multipart.File?
        public var videoUrl: String?
        public var audioUrl: String?
        public var reference: String?

        public init(videoFile: HTTP.Body.Multipart.File? = nil, audioFile: HTTP.Body.Multipart.File? = nil, videoUrl: String? = nil, audioUrl: String? = nil, reference: String? = nil) {
            self.videoFile = videoFile
            self.audioFile = audioFile
            self.videoUrl = videoUrl
            self.audioUrl = audioUrl
            self.reference = reference
        }
    }
}

extension ElevenLabsContracts4.V1.Lipsync.Request.Create.Values.ModelId {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Lipsync.Request.Create.Values {
    public enum ModelId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case elevenLipsyncV1 = "eleven_lipsync_v1"
    }
}

extension ElevenLabsContracts4.V1.Lipsync.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(videoFile: files["video_file"]?.first, audioFile: files["audio_file"]?.first, videoUrl: values.videoUrl, audioUrl: values.audioUrl, reference: values.reference)
    }

    public var values: Values { .init(videoUrl: videoUrl, audioUrl: audioUrl, reference: reference) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["video_file"] = videoFile.map { [$0] }
        parts["audio_file"] = audioFile.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts4.V1.Lipsync.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Absent(ElevenLabsContracts4.V1.Lipsync.Request.Create.Values.ModelId.elevenLipsyncV1)
        public let modelId: ElevenLabsContracts4.V1.Lipsync.Request.Create.Values.ModelId
        public var videoUrl: String?
        public var audioUrl: String?
        public var reference: String?

        public init(videoUrl: String? = nil, audioUrl: String? = nil, reference: String? = nil) {
            self.videoUrl = videoUrl
            self.audioUrl = audioUrl
            self.reference = reference
            self.modelId = .elevenLipsyncV1
        }

        private init(modelId: ElevenLabsContracts4.V1.Lipsync.Request.Create.Values.ModelId, videoUrl: String?, audioUrl: String?, reference: String?) {
            self.modelId = modelId
            self.videoUrl = videoUrl
            self.audioUrl = audioUrl
            self.reference = reference
        }
    }
}
