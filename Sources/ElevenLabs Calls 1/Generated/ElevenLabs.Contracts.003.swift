public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var voices: ElevenLabsContracts.API.V2.Voices { get }
        }
    }
}

extension ElevenLabsContracts.API.V2: HTTP.Interface {}
