public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Llm: Llm.Interface, Sendable {
        public protocol Interface {
            var list: ElevenLabsContracts2.V1.Convai.Llm.List { get }
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Llm: HTTP.Interface {}
