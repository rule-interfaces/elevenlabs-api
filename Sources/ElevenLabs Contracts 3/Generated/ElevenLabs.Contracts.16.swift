public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Voices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var `default`: ElevenLabsContracts3.V1.Voices.Settings.Default { get }
            var edit: ElevenLabsContracts3.V1.Voices.Settings.Edit { get }
            func get(voiceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceSettingsResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Settings: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/voices/collections/{}")
        "v1/voices"
        \.voiceId
        "settings"
    }
}
