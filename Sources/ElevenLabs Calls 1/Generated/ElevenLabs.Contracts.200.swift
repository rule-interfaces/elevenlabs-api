import ElevenLabs_Contracts_1
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public struct Folders: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting {
    public var folders: ElevenLabs.Path.V1.Convai.AgentTesting.Folders { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.AgentTesting.Folders {
    public func create(name: String, parentFolderId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentTestFolderResponseModel {
        try await self.contract.v1.convai.agentTesting.folders.create(ElevenLabsContracts1.V1.Convai.AgentTesting.Folders.Request.Create(name: name, parentFolderId: parentFolderId))
    }
}
