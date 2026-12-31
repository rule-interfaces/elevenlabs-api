public import Coder
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import IETF_RFC_3986

extension ElevenLabs.Path.V1.Reception {
    public struct StaffStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let staffId: String
    }
}

extension ElevenLabs.Path.V1.Reception {
    public func staff(_ staffId: String) -> ElevenLabs.Path.V1.Reception.StaffStep { .init(contract: contract, staffId: staffId) }
}

extension ElevenLabs.Path.V1.Reception.StaffStep {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionStaffResource {
        try await self.contract.v1.reception.staff.get(staffId: self.staffId, ElevenLabsContracts5.V1.Reception.Staff.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func replace(
        xiWorkspaceId: String,
        groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
        ungroupedRank: Int64? = nil,
        name: String? = nil,
        description: String? = nil,
        isActive: Bool? = nil,
        email: String? = nil,
        phone: String? = nil,
        smsNotificationsOptedIn: Bool? = nil,
        photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        locationId: String? = nil,
        workingHours: ElevenLabs.WorkingHours? = nil,
        displayOnBookingPage: Bool? = nil,
        customerFacingName: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionStaffResource {
        try await self.contract.v1.reception.staff.replace(
            staffId: self.staffId,
            ElevenLabsContracts5.V1.Reception.Staff.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Staff.Request.Replace(
                groups: groups,
                ungroupedRank: ungroupedRank,
                name: name,
                description: description,
                isActive: isActive,
                email: email,
                phone: phone,
                smsNotificationsOptedIn: smsNotificationsOptedIn,
                photoUrl: photoUrl,
                locationId: locationId,
                workingHours: workingHours,
                displayOnBookingPage: displayOnBookingPage,
                customerFacingName: customerFacingName
            )
        )
    }

    public func delete(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [String: String] {
        try await self.contract.v1.reception.staff.delete(staffId: self.staffId, ElevenLabsContracts5.V1.Reception.Staff.Request.DeleteHeaders(xiWorkspaceId: xiWorkspaceId))
    }
}
