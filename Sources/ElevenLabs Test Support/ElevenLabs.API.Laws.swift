public import ElevenLabs

extension ElevenLabs.API {
    public enum Laws {}
}

extension ElevenLabs.API.Laws {
    public static func reads(_ call: ElevenLabs.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: ElevenLabs.API.router)
    }
}
