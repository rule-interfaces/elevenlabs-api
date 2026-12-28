public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionResellerWorkspaceTeamResponse: Hashable, Sendable, JSON.Coded {
        public var members: [ElevenLabs.ReceptionTeamMemberResponse]
        public var invites: [ElevenLabs.ReceptionTeamInviteResponse]
        public var maxTeamMembers: Int64
        public var seatsUsed: Int64

        public init(members: [ElevenLabs.ReceptionTeamMemberResponse], invites: [ElevenLabs.ReceptionTeamInviteResponse], maxTeamMembers: Int64, seatsUsed: Int64) {
            self.members = members
            self.invites = invites
            self.maxTeamMembers = maxTeamMembers
            self.seatsUsed = seatsUsed
        }
    }
}
