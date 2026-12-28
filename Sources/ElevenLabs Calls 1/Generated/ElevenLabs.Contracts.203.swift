import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public struct Folder: Sendable {
        package let contract: ElevenLabsContracts.API
        package let folderId: String
    }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public func folder(_ folderId: String) -> ElevenLabs.Path.V1.Convai.AgentTesting.Folder { .init(contract: contract, folderId: folderId) }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting.Folder {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentTestFolderResponseModel { try await self.contract.v1.convai.agentTesting.folders.get(folderId: self.folderId) }

    public func update(name: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAgentTestFolderResponseModel {
        try await self.contract.v1.convai.agentTesting.folders.update(folderId: self.folderId, ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.Update(name: name))
    }

    public func delete(force: Bool? = nil) async throws(ElevenLabs.Failure) {
        try await self.contract.v1.convai.agentTesting.folders.delete(folderId: self.folderId, ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.DeleteQuery(force: force))
    }
}
