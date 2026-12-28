import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SMBToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SMBToolConfig.TypeValue.smb)
        public let type: ElevenLabs.SMBToolConfig.TypeValue
        public var name: String
        public var params: ElevenLabs.SMBToolConfig.Params
        public var description: String?
        public var responseTimeoutSecs: Int64?
        public var disableInterruptions: Bool?
        public var interruptionMode: ElevenLabs.SMBToolConfig.InterruptionMode?
        public var forcePreToolSpeech: Bool?
        public var preToolSpeech: ElevenLabs.SMBToolConfig.PreToolSpeech?
        public var assignments: [ElevenLabs.DynamicVariableAssignment]?
        public var toolCallSound: ElevenLabs.SMBToolConfig.ToolCallSound?
        public var toolCallSoundBehavior: ElevenLabs.SMBToolConfig.ToolCallSoundBehavior?
        public var toolErrorHandlingMode: ElevenLabs.SMBToolConfig.ToolErrorHandlingMode?
        public var largeResultHandling: ElevenLabs.LargeResultHandling?
        public var humanDescription: String?
        public var enabled: Bool?

        public init(
            name: String,
            params: ElevenLabs.SMBToolConfig.Params,
            description: String? = nil,
            responseTimeoutSecs: Int64? = nil,
            disableInterruptions: Bool? = nil,
            interruptionMode: ElevenLabs.SMBToolConfig.InterruptionMode? = nil,
            forcePreToolSpeech: Bool? = nil,
            preToolSpeech: ElevenLabs.SMBToolConfig.PreToolSpeech? = nil,
            assignments: [ElevenLabs.DynamicVariableAssignment]? = nil,
            toolCallSound: ElevenLabs.SMBToolConfig.ToolCallSound? = nil,
            toolCallSoundBehavior: ElevenLabs.SMBToolConfig.ToolCallSoundBehavior? = nil,
            toolErrorHandlingMode: ElevenLabs.SMBToolConfig.ToolErrorHandlingMode? = nil,
            largeResultHandling: ElevenLabs.LargeResultHandling? = nil,
            humanDescription: String? = nil,
            enabled: Bool? = nil
        ) {
            self.name = name
            self.params = params
            self.description = description
            self.responseTimeoutSecs = responseTimeoutSecs
            self.disableInterruptions = disableInterruptions
            self.interruptionMode = interruptionMode
            self.forcePreToolSpeech = forcePreToolSpeech
            self.preToolSpeech = preToolSpeech
            self.assignments = assignments
            self.toolCallSound = toolCallSound
            self.toolCallSoundBehavior = toolCallSoundBehavior
            self.toolErrorHandlingMode = toolErrorHandlingMode
            self.largeResultHandling = largeResultHandling
            self.humanDescription = humanDescription
            self.enabled = enabled
            self.type = .smb
        }

        private init(
            type: ElevenLabs.SMBToolConfig.TypeValue,
            name: String,
            params: ElevenLabs.SMBToolConfig.Params,
            description: String?,
            responseTimeoutSecs: Int64?,
            disableInterruptions: Bool?,
            interruptionMode: ElevenLabs.SMBToolConfig.InterruptionMode?,
            forcePreToolSpeech: Bool?,
            preToolSpeech: ElevenLabs.SMBToolConfig.PreToolSpeech?,
            assignments: [ElevenLabs.DynamicVariableAssignment]?,
            toolCallSound: ElevenLabs.SMBToolConfig.ToolCallSound?,
            toolCallSoundBehavior: ElevenLabs.SMBToolConfig.ToolCallSoundBehavior?,
            toolErrorHandlingMode: ElevenLabs.SMBToolConfig.ToolErrorHandlingMode?,
            largeResultHandling: ElevenLabs.LargeResultHandling?,
            humanDescription: String?,
            enabled: Bool?
        ) {
            self.type = type
            self.name = name
            self.params = params
            self.description = description
            self.responseTimeoutSecs = responseTimeoutSecs
            self.disableInterruptions = disableInterruptions
            self.interruptionMode = interruptionMode
            self.forcePreToolSpeech = forcePreToolSpeech
            self.preToolSpeech = preToolSpeech
            self.assignments = assignments
            self.toolCallSound = toolCallSound
            self.toolCallSoundBehavior = toolCallSoundBehavior
            self.toolErrorHandlingMode = toolErrorHandlingMode
            self.largeResultHandling = largeResultHandling
            self.humanDescription = humanDescription
            self.enabled = enabled
        }
    }
}

extension ElevenLabs.SMBToolConfig.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SMBToolConfig.InterruptionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "disable_during_tool": .disableDuringTool
            case "disable_during_tool_and_turn": .disableDuringToolAndTurn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .disableDuringTool: "disable_during_tool"
        case .disableDuringToolAndTurn: "disable_during_tool_and_turn"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SMBToolConfig.PreToolSpeech {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "force": .force
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .force: "force"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SMBToolConfig.ToolCallSound {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "typing": .typing
            case "elevator1": .elevator1
            case "elevator2": .elevator2
            case "elevator3": .elevator3
            case "elevator4": .elevator4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typing: "typing"
        case .elevator1: "elevator1"
        case .elevator2: "elevator2"
        case .elevator3: "elevator3"
        case .elevator4: "elevator4"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SMBToolConfig.ToolCallSoundBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SMBToolConfig.ToolErrorHandlingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "summarized": .summarized
            case "passthrough": .passthrough
            case "hide": .hide
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .summarized: "summarized"
        case .passthrough: "passthrough"
        case .hide: "hide"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SMBToolConfig.Params {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["smb_tool_type"] == .string("search_clients") { return .searchClientsParams(try ElevenLabs.SearchClientsParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("send_custom_email") { return .sendCustomEmailParams(try ElevenLabs.SendCustomEmailParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_clients") { return .listClientsParams(try ElevenLabs.ListClientsParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("get_client_by_phone") { return .getClientByPhoneParams(try ElevenLabs.GetClientByPhoneParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("create_client") { return .createClientParams(try ElevenLabs.CreateClientParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_client") { return .updateClientParams(try ElevenLabs.UpdateClientParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("delete_client") { return .deleteClientParams(try ElevenLabs.DeleteClientParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_staff") { return .listStaffParams(try ElevenLabs.ListStaffParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("create_staff") { return .createStaffParams(try ElevenLabs.CreateStaffParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_staff") { return .updateStaffParams(try ElevenLabs.UpdateStaffParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("delete_staff") { return .deleteStaffParams(try ElevenLabs.DeleteStaffParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_assets") { return .listAssetsParams(try ElevenLabs.ListAssetsParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("create_asset") { return .createAssetParams(try ElevenLabs.CreateAssetParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_asset") { return .updateAssetParams(try ElevenLabs.UpdateAssetParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("delete_asset") { return .deleteAssetParams(try ElevenLabs.DeleteAssetParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_services") { return .listServicesParams(try ElevenLabs.ListServicesParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("create_service") { return .createServiceParams(try ElevenLabs.CreateServiceParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_service") { return .updateServiceParams(try ElevenLabs.UpdateServiceParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("delete_service") { return .deleteServiceParams(try ElevenLabs.DeleteServiceParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_products") { return .listProductsParams(try ElevenLabs.ListProductsParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("create_product") { return .createProductParams(try ElevenLabs.CreateProductParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_product") { return .updateProductParams(try ElevenLabs.UpdateProductParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("delete_product") { return .deleteProductParams(try ElevenLabs.DeleteProductParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("check_service_availability") {
                    return .checkServiceAvailabilityParams(try ElevenLabs.CheckServiceAvailabilityParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("create_client_appointment") {
                    return .createClientAppointmentParams(try ElevenLabs.CreateClientAppointmentParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("get_client_appointments") {
                    return .getClientAppointmentsParams(try ElevenLabs.GetClientAppointmentsParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("get_appointment_by_confirmation_number") {
                    return .getAppointmentByConfirmationNumberParams(try ElevenLabs.GetAppointmentByConfirmationNumberParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("create_order") { return .createOrderParams(try ElevenLabs.CreateOrderParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("get_order_by_confirmation_number") {
                    return .getOrderByConfirmationNumberParams(try ElevenLabs.GetOrderByConfirmationNumberParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("get_client_orders") { return .getClientOrdersParams(try ElevenLabs.GetClientOrdersParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_order") { return .updateOrderParams(try ElevenLabs.UpdateOrderParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("cancel_order") { return .cancelOrderParams(try ElevenLabs.CancelOrderParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("schedule_group_session") {
                    return .scheduleGroupSessionParams(try ElevenLabs.ScheduleGroupSessionParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("register_for_group_session") {
                    return .registerForGroupSessionParams(try ElevenLabs.RegisterForGroupSessionParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("cancel_group_session_registration") {
                    return .cancelGroupSessionRegistrationParams(try ElevenLabs.CancelGroupSessionRegistrationParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("update_group_session_seats") {
                    return .updateGroupSessionSeatsParams(try ElevenLabs.UpdateGroupSessionSeatsParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("cancel_group_session_for_all") {
                    return .cancelGroupSessionForAllParams(try ElevenLabs.CancelGroupSessionForAllParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("delete_group_session") { return .deleteGroupSessionParams(try ElevenLabs.DeleteGroupSessionParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_calendar_events") { return .listCalendarEventsParams(try ElevenLabs.ListCalendarEventsParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_calendar_event") { return .updateCalendarEventParams(try ElevenLabs.UpdateCalendarEventParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("cancel_calendar_event") { return .cancelCalendarEventParams(try ElevenLabs.CancelCalendarEventParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("restore_calendar_event") {
                    return .restoreCalendarEventParams(try ElevenLabs.RestoreCalendarEventParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("delete_calendar_event") { return .deleteCalendarEventParams(try ElevenLabs.DeleteCalendarEventParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_customer_facing_agents") {
                    return .listCustomerFacingAgentsParams(try ElevenLabs.ListCustomerFacingAgentsParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("get_agent_config") { return .getAgentConfigParams(try ElevenLabs.GetAgentConfigParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_agent_rules") { return .listAgentRulesParams(try ElevenLabs.ListAgentRulesParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("create_agent_rule") { return .createAgentRuleParams(try ElevenLabs.CreateAgentRuleParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_agent_rule") { return .updateAgentRuleParams(try ElevenLabs.UpdateAgentRuleParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("delete_agent_rule") { return .deleteAgentRuleParams(try ElevenLabs.DeleteAgentRuleParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_transfer_rules") { return .listTransferRulesParams(try ElevenLabs.ListTransferRulesParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("create_transfer_rule") { return .createTransferRuleParams(try ElevenLabs.CreateTransferRuleParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_transfer_rule") { return .updateTransferRuleParams(try ElevenLabs.UpdateTransferRuleParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("delete_transfer_rule") { return .deleteTransferRuleParams(try ElevenLabs.DeleteTransferRuleParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_agent_procedures") { return .listAgentProceduresParams(try ElevenLabs.ListAgentProceduresParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_agent_references") { return .listAgentReferencesParams(try ElevenLabs.ListAgentReferencesParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("get_conversation_details") {
                    return .getConversationDetailsParams(try ElevenLabs.GetConversationDetailsParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("create_agent_procedure") {
                    return .createAgentProcedureParams(try ElevenLabs.CreateAgentProcedureParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("update_agent_procedure") {
                    return .updateAgentProcedureParams(try ElevenLabs.UpdateAgentProcedureParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("delete_agent_procedure") {
                    return .deleteAgentProcedureParams(try ElevenLabs.DeleteAgentProcedureParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("list_holidays") { return .listHolidaysParams(try ElevenLabs.ListHolidaysParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_knowledge_gaps") { return .listKnowledgeGapsParams(try ElevenLabs.ListKnowledgeGapsParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("answer_knowledge_gap") { return .answerKnowledgeGapParams(try ElevenLabs.AnswerKnowledgeGapParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_new_activity") { return .listNewActivityParams(try ElevenLabs.ListNewActivityParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("mark_activity_read") { return .markActivityReadParams(try ElevenLabs.MarkActivityReadParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("create_holiday") { return .createHolidayParams(try ElevenLabs.CreateHolidayParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_holiday") { return .updateHolidayParams(try ElevenLabs.UpdateHolidayParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("delete_holiday") { return .deleteHolidayParams(try ElevenLabs.DeleteHolidayParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("get_schedule") { return .getScheduleParams(try ElevenLabs.GetScheduleParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("submit_business_info") { return .submitBusinessInfoParams(try ElevenLabs.SubmitBusinessInfoParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_business_info") { return .updateBusinessInfoParams(try ElevenLabs.UpdateBusinessInfoParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_agent_config") { return .updateAgentConfigParams(try ElevenLabs.UpdateAgentConfigParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("get_analytics_summary") { return .getAnalyticsSummaryParams(try ElevenLabs.GetAnalyticsSummaryParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("get_workspace_plan") { return .getWorkspacePlanParams(try ElevenLabs.GetWorkspacePlanParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("get_booking_page_settings") {
                    return .getBookingPageSettingsParams(try ElevenLabs.GetBookingPageSettingsParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("update_booking_page_settings") {
                    return .updateBookingPageSettingsParams(try ElevenLabs.UpdateBookingPageSettingsParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("update_booking_page_appearance") {
                    return .updateBookingPageAppearanceParams(try ElevenLabs.UpdateBookingPageAppearanceParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("get_booking_slug_status") {
                    return .getBookingSlugStatusParams(try ElevenLabs.GetBookingSlugStatusParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("smb_confirm_change") { return .confirmChangeParams(try ElevenLabs.ConfirmChangeParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("set_booking_slug") { return .setBookingSlugParams(try ElevenLabs.SetBookingSlugParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("list_client_interactions") {
                    return .listClientInteractionsParams(try ElevenLabs.ListClientInteractionsParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("create_client_interaction") {
                    return .createClientInteractionParams(try ElevenLabs.CreateClientInteractionParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("delete_client_interaction") {
                    return .deleteClientInteractionParams(try ElevenLabs.DeleteClientInteractionParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("list_locations") { return .listLocationsParams(try ElevenLabs.ListLocationsParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("create_location") { return .createLocationParams(try ElevenLabs.CreateLocationParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("update_location") { return .updateLocationParams(try ElevenLabs.UpdateLocationParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("delete_location") { return .deleteLocationParams(try ElevenLabs.DeleteLocationParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("leave_message") { return .leaveMessageParams(try ElevenLabs.LeaveMessageParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("create_service_quote_request") {
                    return .createServiceQuoteRequestParams(try ElevenLabs.CreateServiceQuoteRequestParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("create_product_quote_request") {
                    return .createProductQuoteRequestParams(try ElevenLabs.CreateProductQuoteRequestParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("report_knowledge_gap") { return .reportKnowledgeGapParams(try ElevenLabs.ReportKnowledgeGapParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("opt_in_sms_reminder") { return .optInSmsReminderParams(try ElevenLabs.OptInSmsReminderParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("opt_out_sms_reminder") { return .optOutSmsReminderParams(try ElevenLabs.OptOutSmsReminderParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("trigger_user_verification") {
                    return .triggerUserVerificationParams(try ElevenLabs.TriggerUserVerificationParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("validate_user_verification_code") {
                    return .validateUserVerificationCodeParams(try ElevenLabs.ValidateUserVerificationCodeParams.coder.parse(json: json))
                }
                if json.isObject && json["smb_tool_type"] == .string("owner_list_staff") { return .ownerListStaffParams(try ElevenLabs.OwnerListStaffParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("owner_list_assets") { return .ownerListAssetsParams(try ElevenLabs.OwnerListAssetsParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("owner_list_locations") { return .ownerListLocationsParams(try ElevenLabs.OwnerListLocationsParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("owner_list_services") { return .ownerListServicesParams(try ElevenLabs.OwnerListServicesParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("owner_list_products") { return .ownerListProductsParams(try ElevenLabs.OwnerListProductsParams.coder.parse(json: json)) }
                if json.isObject && json["smb_tool_type"] == .string("owner_get_client_appointments") {
                    return .ownerGetClientAppointmentsParams(try ElevenLabs.OwnerGetClientAppointmentsParams.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchClientsParams(let value): try ElevenLabs.SearchClientsParams.coder.json(value)
                case .sendCustomEmailParams(let value): try ElevenLabs.SendCustomEmailParams.coder.json(value)
                case .listClientsParams(let value): try ElevenLabs.ListClientsParams.coder.json(value)
                case .getClientByPhoneParams(let value): try ElevenLabs.GetClientByPhoneParams.coder.json(value)
                case .createClientParams(let value): try ElevenLabs.CreateClientParams.coder.json(value)
                case .updateClientParams(let value): try ElevenLabs.UpdateClientParams.coder.json(value)
                case .deleteClientParams(let value): try ElevenLabs.DeleteClientParams.coder.json(value)
                case .listStaffParams(let value): try ElevenLabs.ListStaffParams.coder.json(value)
                case .createStaffParams(let value): try ElevenLabs.CreateStaffParams.coder.json(value)
                case .updateStaffParams(let value): try ElevenLabs.UpdateStaffParams.coder.json(value)
                case .deleteStaffParams(let value): try ElevenLabs.DeleteStaffParams.coder.json(value)
                case .listAssetsParams(let value): try ElevenLabs.ListAssetsParams.coder.json(value)
                case .createAssetParams(let value): try ElevenLabs.CreateAssetParams.coder.json(value)
                case .updateAssetParams(let value): try ElevenLabs.UpdateAssetParams.coder.json(value)
                case .deleteAssetParams(let value): try ElevenLabs.DeleteAssetParams.coder.json(value)
                case .listServicesParams(let value): try ElevenLabs.ListServicesParams.coder.json(value)
                case .createServiceParams(let value): try ElevenLabs.CreateServiceParams.coder.json(value)
                case .updateServiceParams(let value): try ElevenLabs.UpdateServiceParams.coder.json(value)
                case .deleteServiceParams(let value): try ElevenLabs.DeleteServiceParams.coder.json(value)
                case .listProductsParams(let value): try ElevenLabs.ListProductsParams.coder.json(value)
                case .createProductParams(let value): try ElevenLabs.CreateProductParams.coder.json(value)
                case .updateProductParams(let value): try ElevenLabs.UpdateProductParams.coder.json(value)
                case .deleteProductParams(let value): try ElevenLabs.DeleteProductParams.coder.json(value)
                case .checkServiceAvailabilityParams(let value): try ElevenLabs.CheckServiceAvailabilityParams.coder.json(value)
                case .createClientAppointmentParams(let value): try ElevenLabs.CreateClientAppointmentParams.coder.json(value)
                case .getClientAppointmentsParams(let value): try ElevenLabs.GetClientAppointmentsParams.coder.json(value)
                case .getAppointmentByConfirmationNumberParams(let value): try ElevenLabs.GetAppointmentByConfirmationNumberParams.coder.json(value)
                case .createOrderParams(let value): try ElevenLabs.CreateOrderParams.coder.json(value)
                case .getOrderByConfirmationNumberParams(let value): try ElevenLabs.GetOrderByConfirmationNumberParams.coder.json(value)
                case .getClientOrdersParams(let value): try ElevenLabs.GetClientOrdersParams.coder.json(value)
                case .updateOrderParams(let value): try ElevenLabs.UpdateOrderParams.coder.json(value)
                case .cancelOrderParams(let value): try ElevenLabs.CancelOrderParams.coder.json(value)
                case .scheduleGroupSessionParams(let value): try ElevenLabs.ScheduleGroupSessionParams.coder.json(value)
                case .registerForGroupSessionParams(let value): try ElevenLabs.RegisterForGroupSessionParams.coder.json(value)
                case .cancelGroupSessionRegistrationParams(let value): try ElevenLabs.CancelGroupSessionRegistrationParams.coder.json(value)
                case .updateGroupSessionSeatsParams(let value): try ElevenLabs.UpdateGroupSessionSeatsParams.coder.json(value)
                case .cancelGroupSessionForAllParams(let value): try ElevenLabs.CancelGroupSessionForAllParams.coder.json(value)
                case .deleteGroupSessionParams(let value): try ElevenLabs.DeleteGroupSessionParams.coder.json(value)
                case .listCalendarEventsParams(let value): try ElevenLabs.ListCalendarEventsParams.coder.json(value)
                case .updateCalendarEventParams(let value): try ElevenLabs.UpdateCalendarEventParams.coder.json(value)
                case .cancelCalendarEventParams(let value): try ElevenLabs.CancelCalendarEventParams.coder.json(value)
                case .restoreCalendarEventParams(let value): try ElevenLabs.RestoreCalendarEventParams.coder.json(value)
                case .deleteCalendarEventParams(let value): try ElevenLabs.DeleteCalendarEventParams.coder.json(value)
                case .listCustomerFacingAgentsParams(let value): try ElevenLabs.ListCustomerFacingAgentsParams.coder.json(value)
                case .getAgentConfigParams(let value): try ElevenLabs.GetAgentConfigParams.coder.json(value)
                case .listAgentRulesParams(let value): try ElevenLabs.ListAgentRulesParams.coder.json(value)
                case .createAgentRuleParams(let value): try ElevenLabs.CreateAgentRuleParams.coder.json(value)
                case .updateAgentRuleParams(let value): try ElevenLabs.UpdateAgentRuleParams.coder.json(value)
                case .deleteAgentRuleParams(let value): try ElevenLabs.DeleteAgentRuleParams.coder.json(value)
                case .listTransferRulesParams(let value): try ElevenLabs.ListTransferRulesParams.coder.json(value)
                case .createTransferRuleParams(let value): try ElevenLabs.CreateTransferRuleParams.coder.json(value)
                case .updateTransferRuleParams(let value): try ElevenLabs.UpdateTransferRuleParams.coder.json(value)
                case .deleteTransferRuleParams(let value): try ElevenLabs.DeleteTransferRuleParams.coder.json(value)
                case .listAgentProceduresParams(let value): try ElevenLabs.ListAgentProceduresParams.coder.json(value)
                case .listAgentReferencesParams(let value): try ElevenLabs.ListAgentReferencesParams.coder.json(value)
                case .getConversationDetailsParams(let value): try ElevenLabs.GetConversationDetailsParams.coder.json(value)
                case .createAgentProcedureParams(let value): try ElevenLabs.CreateAgentProcedureParams.coder.json(value)
                case .updateAgentProcedureParams(let value): try ElevenLabs.UpdateAgentProcedureParams.coder.json(value)
                case .deleteAgentProcedureParams(let value): try ElevenLabs.DeleteAgentProcedureParams.coder.json(value)
                case .listHolidaysParams(let value): try ElevenLabs.ListHolidaysParams.coder.json(value)
                case .listKnowledgeGapsParams(let value): try ElevenLabs.ListKnowledgeGapsParams.coder.json(value)
                case .answerKnowledgeGapParams(let value): try ElevenLabs.AnswerKnowledgeGapParams.coder.json(value)
                case .listNewActivityParams(let value): try ElevenLabs.ListNewActivityParams.coder.json(value)
                case .markActivityReadParams(let value): try ElevenLabs.MarkActivityReadParams.coder.json(value)
                case .createHolidayParams(let value): try ElevenLabs.CreateHolidayParams.coder.json(value)
                case .updateHolidayParams(let value): try ElevenLabs.UpdateHolidayParams.coder.json(value)
                case .deleteHolidayParams(let value): try ElevenLabs.DeleteHolidayParams.coder.json(value)
                case .getScheduleParams(let value): try ElevenLabs.GetScheduleParams.coder.json(value)
                case .submitBusinessInfoParams(let value): try ElevenLabs.SubmitBusinessInfoParams.coder.json(value)
                case .updateBusinessInfoParams(let value): try ElevenLabs.UpdateBusinessInfoParams.coder.json(value)
                case .updateAgentConfigParams(let value): try ElevenLabs.UpdateAgentConfigParams.coder.json(value)
                case .getAnalyticsSummaryParams(let value): try ElevenLabs.GetAnalyticsSummaryParams.coder.json(value)
                case .getWorkspacePlanParams(let value): try ElevenLabs.GetWorkspacePlanParams.coder.json(value)
                case .getBookingPageSettingsParams(let value): try ElevenLabs.GetBookingPageSettingsParams.coder.json(value)
                case .updateBookingPageSettingsParams(let value): try ElevenLabs.UpdateBookingPageSettingsParams.coder.json(value)
                case .updateBookingPageAppearanceParams(let value): try ElevenLabs.UpdateBookingPageAppearanceParams.coder.json(value)
                case .getBookingSlugStatusParams(let value): try ElevenLabs.GetBookingSlugStatusParams.coder.json(value)
                case .confirmChangeParams(let value): try ElevenLabs.ConfirmChangeParams.coder.json(value)
                case .setBookingSlugParams(let value): try ElevenLabs.SetBookingSlugParams.coder.json(value)
                case .listClientInteractionsParams(let value): try ElevenLabs.ListClientInteractionsParams.coder.json(value)
                case .createClientInteractionParams(let value): try ElevenLabs.CreateClientInteractionParams.coder.json(value)
                case .deleteClientInteractionParams(let value): try ElevenLabs.DeleteClientInteractionParams.coder.json(value)
                case .listLocationsParams(let value): try ElevenLabs.ListLocationsParams.coder.json(value)
                case .createLocationParams(let value): try ElevenLabs.CreateLocationParams.coder.json(value)
                case .updateLocationParams(let value): try ElevenLabs.UpdateLocationParams.coder.json(value)
                case .deleteLocationParams(let value): try ElevenLabs.DeleteLocationParams.coder.json(value)
                case .leaveMessageParams(let value): try ElevenLabs.LeaveMessageParams.coder.json(value)
                case .createServiceQuoteRequestParams(let value): try ElevenLabs.CreateServiceQuoteRequestParams.coder.json(value)
                case .createProductQuoteRequestParams(let value): try ElevenLabs.CreateProductQuoteRequestParams.coder.json(value)
                case .reportKnowledgeGapParams(let value): try ElevenLabs.ReportKnowledgeGapParams.coder.json(value)
                case .optInSmsReminderParams(let value): try ElevenLabs.OptInSmsReminderParams.coder.json(value)
                case .optOutSmsReminderParams(let value): try ElevenLabs.OptOutSmsReminderParams.coder.json(value)
                case .triggerUserVerificationParams(let value): try ElevenLabs.TriggerUserVerificationParams.coder.json(value)
                case .validateUserVerificationCodeParams(let value): try ElevenLabs.ValidateUserVerificationCodeParams.coder.json(value)
                case .ownerListStaffParams(let value): try ElevenLabs.OwnerListStaffParams.coder.json(value)
                case .ownerListAssetsParams(let value): try ElevenLabs.OwnerListAssetsParams.coder.json(value)
                case .ownerListLocationsParams(let value): try ElevenLabs.OwnerListLocationsParams.coder.json(value)
                case .ownerListServicesParams(let value): try ElevenLabs.OwnerListServicesParams.coder.json(value)
                case .ownerListProductsParams(let value): try ElevenLabs.OwnerListProductsParams.coder.json(value)
                case .ownerGetClientAppointmentsParams(let value): try ElevenLabs.OwnerGetClientAppointmentsParams.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SMBToolConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smb
    }
}

extension ElevenLabs.SMBToolConfig {
    public enum InterruptionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case disableDuringTool
        case disableDuringToolAndTurn
        case other(String)
    }
}

extension ElevenLabs.SMBToolConfig {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case force
        case off
        case other(String)
    }
}

extension ElevenLabs.SMBToolConfig {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}

extension ElevenLabs.SMBToolConfig {
    public enum ToolCallSoundBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case other(String)
    }
}

extension ElevenLabs.SMBToolConfig {
    public enum ToolErrorHandlingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case summarized
        case passthrough
        case hide
        case other(String)
    }
}

extension ElevenLabs.SMBToolConfig {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case searchClientsParams(ElevenLabs.SearchClientsParams)
        indirect case sendCustomEmailParams(ElevenLabs.SendCustomEmailParams)
        indirect case listClientsParams(ElevenLabs.ListClientsParams)
        indirect case getClientByPhoneParams(ElevenLabs.GetClientByPhoneParams)
        indirect case createClientParams(ElevenLabs.CreateClientParams)
        indirect case updateClientParams(ElevenLabs.UpdateClientParams)
        indirect case deleteClientParams(ElevenLabs.DeleteClientParams)
        indirect case listStaffParams(ElevenLabs.ListStaffParams)
        indirect case createStaffParams(ElevenLabs.CreateStaffParams)
        indirect case updateStaffParams(ElevenLabs.UpdateStaffParams)
        indirect case deleteStaffParams(ElevenLabs.DeleteStaffParams)
        indirect case listAssetsParams(ElevenLabs.ListAssetsParams)
        indirect case createAssetParams(ElevenLabs.CreateAssetParams)
        indirect case updateAssetParams(ElevenLabs.UpdateAssetParams)
        indirect case deleteAssetParams(ElevenLabs.DeleteAssetParams)
        indirect case listServicesParams(ElevenLabs.ListServicesParams)
        indirect case createServiceParams(ElevenLabs.CreateServiceParams)
        indirect case updateServiceParams(ElevenLabs.UpdateServiceParams)
        indirect case deleteServiceParams(ElevenLabs.DeleteServiceParams)
        indirect case listProductsParams(ElevenLabs.ListProductsParams)
        indirect case createProductParams(ElevenLabs.CreateProductParams)
        indirect case updateProductParams(ElevenLabs.UpdateProductParams)
        indirect case deleteProductParams(ElevenLabs.DeleteProductParams)
        indirect case checkServiceAvailabilityParams(ElevenLabs.CheckServiceAvailabilityParams)
        indirect case createClientAppointmentParams(ElevenLabs.CreateClientAppointmentParams)
        indirect case getClientAppointmentsParams(ElevenLabs.GetClientAppointmentsParams)
        indirect case getAppointmentByConfirmationNumberParams(ElevenLabs.GetAppointmentByConfirmationNumberParams)
        indirect case createOrderParams(ElevenLabs.CreateOrderParams)
        indirect case getOrderByConfirmationNumberParams(ElevenLabs.GetOrderByConfirmationNumberParams)
        indirect case getClientOrdersParams(ElevenLabs.GetClientOrdersParams)
        indirect case updateOrderParams(ElevenLabs.UpdateOrderParams)
        indirect case cancelOrderParams(ElevenLabs.CancelOrderParams)
        indirect case scheduleGroupSessionParams(ElevenLabs.ScheduleGroupSessionParams)
        indirect case registerForGroupSessionParams(ElevenLabs.RegisterForGroupSessionParams)
        indirect case cancelGroupSessionRegistrationParams(ElevenLabs.CancelGroupSessionRegistrationParams)
        indirect case updateGroupSessionSeatsParams(ElevenLabs.UpdateGroupSessionSeatsParams)
        indirect case cancelGroupSessionForAllParams(ElevenLabs.CancelGroupSessionForAllParams)
        indirect case deleteGroupSessionParams(ElevenLabs.DeleteGroupSessionParams)
        indirect case listCalendarEventsParams(ElevenLabs.ListCalendarEventsParams)
        indirect case updateCalendarEventParams(ElevenLabs.UpdateCalendarEventParams)
        indirect case cancelCalendarEventParams(ElevenLabs.CancelCalendarEventParams)
        indirect case restoreCalendarEventParams(ElevenLabs.RestoreCalendarEventParams)
        indirect case deleteCalendarEventParams(ElevenLabs.DeleteCalendarEventParams)
        indirect case listCustomerFacingAgentsParams(ElevenLabs.ListCustomerFacingAgentsParams)
        indirect case getAgentConfigParams(ElevenLabs.GetAgentConfigParams)
        indirect case listAgentRulesParams(ElevenLabs.ListAgentRulesParams)
        indirect case createAgentRuleParams(ElevenLabs.CreateAgentRuleParams)
        indirect case updateAgentRuleParams(ElevenLabs.UpdateAgentRuleParams)
        indirect case deleteAgentRuleParams(ElevenLabs.DeleteAgentRuleParams)
        indirect case listTransferRulesParams(ElevenLabs.ListTransferRulesParams)
        indirect case createTransferRuleParams(ElevenLabs.CreateTransferRuleParams)
        indirect case updateTransferRuleParams(ElevenLabs.UpdateTransferRuleParams)
        indirect case deleteTransferRuleParams(ElevenLabs.DeleteTransferRuleParams)
        indirect case listAgentProceduresParams(ElevenLabs.ListAgentProceduresParams)
        indirect case listAgentReferencesParams(ElevenLabs.ListAgentReferencesParams)
        indirect case getConversationDetailsParams(ElevenLabs.GetConversationDetailsParams)
        indirect case createAgentProcedureParams(ElevenLabs.CreateAgentProcedureParams)
        indirect case updateAgentProcedureParams(ElevenLabs.UpdateAgentProcedureParams)
        indirect case deleteAgentProcedureParams(ElevenLabs.DeleteAgentProcedureParams)
        indirect case listHolidaysParams(ElevenLabs.ListHolidaysParams)
        indirect case listKnowledgeGapsParams(ElevenLabs.ListKnowledgeGapsParams)
        indirect case answerKnowledgeGapParams(ElevenLabs.AnswerKnowledgeGapParams)
        indirect case listNewActivityParams(ElevenLabs.ListNewActivityParams)
        indirect case markActivityReadParams(ElevenLabs.MarkActivityReadParams)
        indirect case createHolidayParams(ElevenLabs.CreateHolidayParams)
        indirect case updateHolidayParams(ElevenLabs.UpdateHolidayParams)
        indirect case deleteHolidayParams(ElevenLabs.DeleteHolidayParams)
        indirect case getScheduleParams(ElevenLabs.GetScheduleParams)
        indirect case submitBusinessInfoParams(ElevenLabs.SubmitBusinessInfoParams)
        indirect case updateBusinessInfoParams(ElevenLabs.UpdateBusinessInfoParams)
        indirect case updateAgentConfigParams(ElevenLabs.UpdateAgentConfigParams)
        indirect case getAnalyticsSummaryParams(ElevenLabs.GetAnalyticsSummaryParams)
        indirect case getWorkspacePlanParams(ElevenLabs.GetWorkspacePlanParams)
        indirect case getBookingPageSettingsParams(ElevenLabs.GetBookingPageSettingsParams)
        indirect case updateBookingPageSettingsParams(ElevenLabs.UpdateBookingPageSettingsParams)
        indirect case updateBookingPageAppearanceParams(ElevenLabs.UpdateBookingPageAppearanceParams)
        indirect case getBookingSlugStatusParams(ElevenLabs.GetBookingSlugStatusParams)
        indirect case confirmChangeParams(ElevenLabs.ConfirmChangeParams)
        indirect case setBookingSlugParams(ElevenLabs.SetBookingSlugParams)
        indirect case listClientInteractionsParams(ElevenLabs.ListClientInteractionsParams)
        indirect case createClientInteractionParams(ElevenLabs.CreateClientInteractionParams)
        indirect case deleteClientInteractionParams(ElevenLabs.DeleteClientInteractionParams)
        indirect case listLocationsParams(ElevenLabs.ListLocationsParams)
        indirect case createLocationParams(ElevenLabs.CreateLocationParams)
        indirect case updateLocationParams(ElevenLabs.UpdateLocationParams)
        indirect case deleteLocationParams(ElevenLabs.DeleteLocationParams)
        indirect case leaveMessageParams(ElevenLabs.LeaveMessageParams)
        indirect case createServiceQuoteRequestParams(ElevenLabs.CreateServiceQuoteRequestParams)
        indirect case createProductQuoteRequestParams(ElevenLabs.CreateProductQuoteRequestParams)
        indirect case reportKnowledgeGapParams(ElevenLabs.ReportKnowledgeGapParams)
        indirect case optInSmsReminderParams(ElevenLabs.OptInSmsReminderParams)
        indirect case optOutSmsReminderParams(ElevenLabs.OptOutSmsReminderParams)
        indirect case triggerUserVerificationParams(ElevenLabs.TriggerUserVerificationParams)
        indirect case validateUserVerificationCodeParams(ElevenLabs.ValidateUserVerificationCodeParams)
        indirect case ownerListStaffParams(ElevenLabs.OwnerListStaffParams)
        indirect case ownerListAssetsParams(ElevenLabs.OwnerListAssetsParams)
        indirect case ownerListLocationsParams(ElevenLabs.OwnerListLocationsParams)
        indirect case ownerListServicesParams(ElevenLabs.OwnerListServicesParams)
        indirect case ownerListProductsParams(ElevenLabs.OwnerListProductsParams)
        indirect case ownerGetClientAppointmentsParams(ElevenLabs.OwnerGetClientAppointmentsParams)
        case other(JSON)
    }
}
