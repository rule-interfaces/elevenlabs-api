public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts5.V1.Reception {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Team: Team.Interface, Sendable {
        public protocol Interface {
            var members: ElevenLabsContracts5.V1.Reception.Team.Members { get }
            var invites: ElevenLabsContracts5.V1.Reception.Team.Invites { get }
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Team: HTTP.Interface {}
