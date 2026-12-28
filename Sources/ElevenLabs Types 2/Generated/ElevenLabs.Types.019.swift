import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceCreateServiceAccountResponseModel: Hashable, Sendable, JSON.Coded {
        @Named("service-account-user-id")
        public var serviceAccountUserId: String

        public init(serviceAccountUserId: String) {
            self.serviceAccountUserId = serviceAccountUserId
        }
    }
}
