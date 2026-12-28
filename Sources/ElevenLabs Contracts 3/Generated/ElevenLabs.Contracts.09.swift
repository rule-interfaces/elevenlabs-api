public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AudioEffects: AudioEffects.Interface, Sendable {
        public protocol Interface {
            var catalog: ElevenLabsContracts3.V1.AudioEffects.Catalog { get }
        }
    }
}

extension ElevenLabsContracts3.V1.AudioEffects: HTTP.Interface {}
