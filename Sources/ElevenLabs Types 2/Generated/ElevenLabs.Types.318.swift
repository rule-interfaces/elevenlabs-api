import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterForGroupSessionParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.RegisterForGroupSessionParams.SmbToolType.registerForGroupSession)
        public let smbToolType: ElevenLabs.RegisterForGroupSessionParams.SmbToolType

        public init() {
            self.smbToolType = .registerForGroupSession
        }

        private init(smbToolType: ElevenLabs.RegisterForGroupSessionParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.RegisterForGroupSessionParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.RegisterForGroupSessionParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case registerForGroupSession = "register_for_group_session"
    }
}
