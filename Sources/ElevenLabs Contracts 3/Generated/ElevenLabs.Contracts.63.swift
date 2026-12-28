public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Dubbing.Resource {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Render: Render.Interface, Sendable {
        public protocol Interface {
            func create(
                dubbingId: String,
                language: String,
                _ request: ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.DubbingRenderResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Render: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Render.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dubbing/resource"
        \.dubbingId
        "render"
        \.language
        HTTP.Body.json(ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Render {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var renderType: ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request.Create.RenderType
        public var normalizeVolume: Bool?

        public init(renderType: ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request.Create.RenderType, normalizeVolume: Bool? = nil) {
            self.renderType = renderType
            self.normalizeVolume = normalizeVolume
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request.Create.RenderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mp4": .mp4
            case "aac": .aac
            case "mp3": .mp3
            case "wav": .wav
            case "aaf": .aaf
            case "tracks_zip": .tracksZip
            case "clips_zip": .clipsZip
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mp4: "mp4"
        case .aac: "aac"
        case .mp3: "mp3"
        case .wav: "wav"
        case .aaf: "aaf"
        case .tracksZip: "tracks_zip"
        case .clipsZip: "clips_zip"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Render.Request.Create {
    public enum RenderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp4
        case aac
        case mp3
        case wav
        case aaf
        case tracksZip
        case clipsZip
        case zip
        case other(String)
    }
}
