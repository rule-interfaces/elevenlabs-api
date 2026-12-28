public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.AudioNative {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAudioNativeProjectSettingsResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.AudioNative.Settings: HTTP.Interface {}

extension ElevenLabsContracts3.V1.AudioNative.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/audio-native"
        \.projectId
        "settings"
    }
}
