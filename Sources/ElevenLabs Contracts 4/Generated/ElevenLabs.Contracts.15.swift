public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts4.V1.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            var disable: ElevenLabsContracts4.V1.Workspaces.ApiKeys.Disable { get }
            var thirdPartyDisabling: ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling { get }
        }
    }
}

extension ElevenLabsContracts4.V1.Workspaces.ApiKeys: HTTP.Interface {}
