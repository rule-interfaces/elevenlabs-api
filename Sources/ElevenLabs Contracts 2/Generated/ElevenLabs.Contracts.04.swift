public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var phoneNumbers: ElevenLabsContracts2.V1.Convai.V2.PhoneNumbers { get }
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.V2: HTTP.Interface {}
