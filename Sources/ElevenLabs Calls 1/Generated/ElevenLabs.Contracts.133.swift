public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import JSON

extension ElevenLabs.Path.V1.Workspace {
    public struct Resource: Sendable {
        package let contract: ElevenLabsContracts.API
        package let resourceId: String
    }
}

extension ElevenLabs.Path.V1.Workspace {
    public func resource(_ resourceId: String) -> ElevenLabs.Path.V1.Workspace.Resource { .init(contract: contract, resourceId: resourceId) }
}

extension ElevenLabs.Path.V1.Workspace.Resource {
    public func get(resourceType: ElevenLabsContracts4.V1.Workspace.Resources.Request.GetQuery.ResourceType) async throws(ElevenLabs.Failure) -> ElevenLabs.ResourceMetadataResponseModel {
        try await self.contract.v1.workspace.resources.get(resourceId: self.resourceId, ElevenLabsContracts4.V1.Workspace.Resources.Request.GetQuery(resourceType: resourceType))
    }

    public func share(
        role: ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.Role,
        resourceType: ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.ResourceType,
        userEmail: String? = nil,
        groupId: String? = nil,
        workspaceApiKeyId: String? = nil
    ) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.workspace.resources.share(
            resourceId: self.resourceId,
            ElevenLabsContracts4.V1.Workspace.Resources.Request.Share(role: role, resourceType: resourceType, userEmail: userEmail, groupId: groupId, workspaceApiKeyId: workspaceApiKeyId)
        )
    }

    public func unshare(
        resourceType: ElevenLabsContracts4.V1.Workspace.Resources.Request.Unshare.ResourceType,
        userEmail: String? = nil,
        groupId: String? = nil,
        workspaceApiKeyId: String? = nil
    ) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.workspace.resources.unshare(
            resourceId: self.resourceId,
            ElevenLabsContracts4.V1.Workspace.Resources.Request.Unshare(resourceType: resourceType, userEmail: userEmail, groupId: groupId, workspaceApiKeyId: workspaceApiKeyId)
        )
    }
}
