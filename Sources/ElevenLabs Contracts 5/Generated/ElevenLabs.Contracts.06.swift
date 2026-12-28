public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts5.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Flows: Flows.Interface, Sendable {
        public protocol Interface {
            var video: ElevenLabsContracts5.V1.Flows.Video { get }
            var image: ElevenLabsContracts5.V1.Flows.Image { get }
            var textToSpeech: ElevenLabsContracts5.V1.Flows.TextToSpeech { get }
            var templates: ElevenLabsContracts5.V1.Flows.Templates { get }
        }
    }
}

extension ElevenLabsContracts5.V1.Flows: HTTP.Interface {}
