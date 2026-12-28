public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferenceVideo: Hashable, Sendable, JSON.Coded {
        public var generationId: String?
        public var contentAssetId: String?
        public var templateNodeId: String?
        public var studioClip: ElevenLabs.StudioClipLocator?

        public init(generationId: String? = nil, contentAssetId: String? = nil, templateNodeId: String? = nil, studioClip: ElevenLabs.StudioClipLocator? = nil) {
            self.generationId = generationId
            self.contentAssetId = contentAssetId
            self.templateNodeId = templateNodeId
            self.studioClip = studioClip
        }
    }
}
