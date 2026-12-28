import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceServiceAccountListResponseModel: Hashable, Sendable, JSON.Coded {
        @Named("service-accounts")
        public var serviceAccounts: [ElevenLabs.WorkspaceServiceAccountResponseModel]

        public init(serviceAccounts: [ElevenLabs.WorkspaceServiceAccountResponseModel]) {
            self.serviceAccounts = serviceAccounts
        }
    }
}
