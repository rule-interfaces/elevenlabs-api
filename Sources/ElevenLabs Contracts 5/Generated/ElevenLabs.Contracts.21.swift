public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts5.V1.Reception {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumbers: PhoneNumbers.Interface, Sendable {
        public protocol Interface {
            var assignments: ElevenLabsContracts5.V1.Reception.PhoneNumbers.Assignments { get }
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.PhoneNumbers: HTTP.Interface {}
