public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var characterStats: ElevenLabsContracts4.V1.Usage.CharacterStats { get }
        }
    }
}

extension ElevenLabsContracts4.V1.Usage: HTTP.Interface {}
