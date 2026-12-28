public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1 {
    public struct Assets: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var assets: ElevenLabs.Path.V1.Assets { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Assets {
    public func list(pageSize: Int64? = nil, cursor: String? = nil, search: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AssetListResponse {
        try await self.contract.v1.assets.list(ElevenLabsContracts5.V1.Assets.Request.ListQuery(pageSize: pageSize, cursor: cursor, search: search))
    }

    public func create(asset: HTTP.Body.Multipart.File, name: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AssetResponse {
        try await self.contract.v1.assets.create(ElevenLabsContracts5.V1.Assets.Request.Create(asset: asset, name: name))
    }
}
