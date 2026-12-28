public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserMemory: UserMemory.Interface, Sendable {
        public protocol Interface {
            var erase: ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Erase { get }
            var facts: ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Facts { get }
            var entities: ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Entities { get }
            var export: ElevenLabsContracts1.V1.Convai.Agents.UserMemory.Export { get }
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.UserMemory: HTTP.Interface {}
