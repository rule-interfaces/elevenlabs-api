public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LlmUsage: LlmUsage.Interface, Sendable {
        public protocol Interface {
            var calculate: ElevenLabsContracts2.V1.Convai.LlmUsage.Calculate { get }
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.LlmUsage: HTTP.Interface {}
