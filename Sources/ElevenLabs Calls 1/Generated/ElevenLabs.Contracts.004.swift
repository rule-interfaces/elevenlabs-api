import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_3
import ElevenLabs_Contracts_4
import ElevenLabs_Contracts_5
import ElevenLabs_Contracts_6
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: ElevenLabsContracts.API.V1 { get }
            var v2: ElevenLabsContracts.API.V2 { get }
        }
    }
}

extension ElevenLabsContracts.API: HTTP.Interface {}
