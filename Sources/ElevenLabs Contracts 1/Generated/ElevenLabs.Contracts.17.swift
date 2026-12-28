public import ElevenLabs_Types
public import ElevenLabs_Types_1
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

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HoldAudio: HoldAudio.Interface, Sendable {
        public protocol Interface {
            func create(agentId: String, _ request: ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.PostAgentHoldAudioResponseModel
            func delete(agentId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteAgentHoldAudioResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.HoldAudio: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents"
        \.agentId
        "hold-audio"
        HTTP.Body.multipart(ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/agents"
        \.agentId
        "hold-audio"
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.HoldAudio {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var holdAudioFile: HTTP.Body.Multipart.File

        public init(holdAudioFile: HTTP.Body.Multipart.File) {
            self.holdAudioFile = holdAudioFile
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let holdAudioFile = files["hold_audio_file"]?.first else { return nil }
        self.init(holdAudioFile: holdAudioFile)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["hold_audio_file"] = [holdAudioFile]
        return parts
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.HoldAudio.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
