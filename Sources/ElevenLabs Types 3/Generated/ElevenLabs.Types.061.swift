public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MusicFinetunePageResponseModel: Hashable, Sendable, JSON.Coded {
        public var finetunes: [ElevenLabs.MusicFinetuneResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(finetunes: [ElevenLabs.MusicFinetuneResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.finetunes = finetunes
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderDeliverablesResponse: Hashable, Sendable, JSON.Coded {
        public var deliverables: [ElevenLabs.DeliverableInfo]

        public init(deliverables: [ElevenLabs.DeliverableInfo]) {
            self.deliverables = deliverables
        }
    }
}
