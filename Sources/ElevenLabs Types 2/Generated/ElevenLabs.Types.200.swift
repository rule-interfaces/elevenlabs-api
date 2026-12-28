public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetTextContents: Hashable, Sendable, JSON.Coded {
        public var mainLabel: String?
        public var startCall: String?
        public var startChat: String?
        public var newCall: String?
        public var resumeCall: String?
        public var endCall: String?
        public var endChat: String?
        public var muteMicrophone: String?
        public var changeLanguage: String?
        public var collapse: String?
        public var expand: String?
        public var expandWidget: String?
        public var collapseWidget: String?
        public var dismiss: String?
        public var openChat: String?
        public var copied: String?
        public var acceptTerms: String?
        public var dismissTerms: String?
        public var endChatConfirmationTitle: String?
        public var endChatConfirmationDescription: String?
        public var endCallConfirmationTitle: String?
        public var endCallConfirmationDescription: String?
        public var endCallConfirm: String?
        public var cancelEndConfirmation: String?
        public var listeningStatus: String?
        public var speakingStatus: String?
        public var connectingStatus: String?
        public var reconnectingStatus: String?
        public var chattingStatus: String?
        public var queueWaitingStatus: String?
        public var queueWaitingStatusShort: String?
        public var inputLabel: String?
        public var inputPlaceholder: String?
        public var inputPlaceholderTextOnly: String?
        public var inputPlaceholderNewConversation: String?
        public var userEndedConversation: String?
        public var agentEndedConversation: String?
        public var conversationId: String?
        public var errorOccurred: String?
        public var queueTimedOut: String?
        public var copyId: String?
        public var initiateFeedback: String?
        public var requestFollowUpFeedback: String?
        public var thanksForFeedback: String?
        public var thanksForFeedbackDetails: String?
        public var followUpFeedbackPlaceholder: String?
        public var submit: String?
        public var goBack: String?
        public var sendMessage: String?
        public var textMode: String?
        public var voiceMode: String?
        public var voiceModeLabel: String?
        public var textModeLabel: String?
        public var switchedToTextMode: String?
        public var switchedToVoiceMode: String?
        public var copy: String?
        public var download: String?
        public var wrap: String?
        public var agentWorking: String?
        public var agentDone: String?
        public var agentError: String?
        public var attachFile: String?
        public var removeFile: String?
        public var fileUploadError: String?
        public var fileTypeUnsupported: String?
        public var fileTooLarge: String?
        public var fileLimitReached: String?
        public var typingIndicator: String?
        public var thinkingStatus: String?
        public var richContentUnavailable: String?
        public var carouselPrevious: String?
        public var carouselNext: String?
        public var newMessage: String?
        public var newMessages: String?

        @inline(never)
        public init(
            mainLabel: String? = nil,
            startCall: String? = nil,
            startChat: String? = nil,
            newCall: String? = nil,
            resumeCall: String? = nil,
            endCall: String? = nil,
            endChat: String? = nil,
            muteMicrophone: String? = nil,
            changeLanguage: String? = nil,
            collapse: String? = nil,
            expand: String? = nil,
            expandWidget: String? = nil,
            collapseWidget: String? = nil,
            dismiss: String? = nil,
            openChat: String? = nil,
            copied: String? = nil,
            acceptTerms: String? = nil,
            dismissTerms: String? = nil,
            endChatConfirmationTitle: String? = nil,
            endChatConfirmationDescription: String? = nil,
            endCallConfirmationTitle: String? = nil,
            endCallConfirmationDescription: String? = nil,
            endCallConfirm: String? = nil,
            cancelEndConfirmation: String? = nil,
            listeningStatus: String? = nil,
            speakingStatus: String? = nil,
            connectingStatus: String? = nil,
            reconnectingStatus: String? = nil,
            chattingStatus: String? = nil,
            queueWaitingStatus: String? = nil,
            queueWaitingStatusShort: String? = nil,
            inputLabel: String? = nil,
            inputPlaceholder: String? = nil,
            inputPlaceholderTextOnly: String? = nil,
            inputPlaceholderNewConversation: String? = nil,
            userEndedConversation: String? = nil,
            agentEndedConversation: String? = nil,
            conversationId: String? = nil,
            errorOccurred: String? = nil,
            queueTimedOut: String? = nil,
            copyId: String? = nil,
            initiateFeedback: String? = nil,
            requestFollowUpFeedback: String? = nil,
            thanksForFeedback: String? = nil,
            thanksForFeedbackDetails: String? = nil,
            followUpFeedbackPlaceholder: String? = nil,
            submit: String? = nil,
            goBack: String? = nil,
            sendMessage: String? = nil,
            textMode: String? = nil,
            voiceMode: String? = nil,
            voiceModeLabel: String? = nil,
            textModeLabel: String? = nil,
            switchedToTextMode: String? = nil,
            switchedToVoiceMode: String? = nil,
            copy: String? = nil,
            download: String? = nil,
            wrap: String? = nil,
            agentWorking: String? = nil,
            agentDone: String? = nil,
            agentError: String? = nil,
            attachFile: String? = nil,
            removeFile: String? = nil,
            fileUploadError: String? = nil,
            fileTypeUnsupported: String? = nil,
            fileTooLarge: String? = nil,
            fileLimitReached: String? = nil,
            typingIndicator: String? = nil,
            thinkingStatus: String? = nil,
            richContentUnavailable: String? = nil,
            carouselPrevious: String? = nil,
            carouselNext: String? = nil,
            newMessage: String? = nil,
            newMessages: String? = nil
        ) {
            self.mainLabel = mainLabel
            self.startCall = startCall
            self.startChat = startChat
            self.newCall = newCall
            self.resumeCall = resumeCall
            self.endCall = endCall
            self.endChat = endChat
            self.muteMicrophone = muteMicrophone
            self.changeLanguage = changeLanguage
            self.collapse = collapse
            self.expand = expand
            self.expandWidget = expandWidget
            self.collapseWidget = collapseWidget
            self.dismiss = dismiss
            self.openChat = openChat
            self.copied = copied
            self.acceptTerms = acceptTerms
            self.dismissTerms = dismissTerms
            self.endChatConfirmationTitle = endChatConfirmationTitle
            self.endChatConfirmationDescription = endChatConfirmationDescription
            self.endCallConfirmationTitle = endCallConfirmationTitle
            self.endCallConfirmationDescription = endCallConfirmationDescription
            self.endCallConfirm = endCallConfirm
            self.cancelEndConfirmation = cancelEndConfirmation
            self.listeningStatus = listeningStatus
            self.speakingStatus = speakingStatus
            self.connectingStatus = connectingStatus
            self.reconnectingStatus = reconnectingStatus
            self.chattingStatus = chattingStatus
            self.queueWaitingStatus = queueWaitingStatus
            self.queueWaitingStatusShort = queueWaitingStatusShort
            self.inputLabel = inputLabel
            self.inputPlaceholder = inputPlaceholder
            self.inputPlaceholderTextOnly = inputPlaceholderTextOnly
            self.inputPlaceholderNewConversation = inputPlaceholderNewConversation
            self.userEndedConversation = userEndedConversation
            self.agentEndedConversation = agentEndedConversation
            self.conversationId = conversationId
            self.errorOccurred = errorOccurred
            self.queueTimedOut = queueTimedOut
            self.copyId = copyId
            self.initiateFeedback = initiateFeedback
            self.requestFollowUpFeedback = requestFollowUpFeedback
            self.thanksForFeedback = thanksForFeedback
            self.thanksForFeedbackDetails = thanksForFeedbackDetails
            self.followUpFeedbackPlaceholder = followUpFeedbackPlaceholder
            self.submit = submit
            self.goBack = goBack
            self.sendMessage = sendMessage
            self.textMode = textMode
            self.voiceMode = voiceMode
            self.voiceModeLabel = voiceModeLabel
            self.textModeLabel = textModeLabel
            self.switchedToTextMode = switchedToTextMode
            self.switchedToVoiceMode = switchedToVoiceMode
            self.copy = copy
            self.download = download
            self.wrap = wrap
            self.agentWorking = agentWorking
            self.agentDone = agentDone
            self.agentError = agentError
            self.attachFile = attachFile
            self.removeFile = removeFile
            self.fileUploadError = fileUploadError
            self.fileTypeUnsupported = fileTypeUnsupported
            self.fileTooLarge = fileTooLarge
            self.fileLimitReached = fileLimitReached
            self.typingIndicator = typingIndicator
            self.thinkingStatus = thinkingStatus
            self.richContentUnavailable = richContentUnavailable
            self.carouselPrevious = carouselPrevious
            self.carouselNext = carouselNext
            self.newMessage = newMessage
            self.newMessages = newMessages
        }
    }
}
