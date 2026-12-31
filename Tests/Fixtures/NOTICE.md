# Notice

`openapi.json` in this folder is ElevenLabs' description of the ElevenLabs API, copied unchanged from
https://github.com/elevenlabs/cli, where its path on `main` is `cli/elevenlabs/openapi0.json`. The weekly update (`.github/workflows/update.yml`) copies it again,
from the address in `source.json`, so the history of the file says when each copy was made.

Copyright ElevenLabs. It is licensed under the MIT licence, the text of which is in `LICENSE`, unchanged from `LICENSE` there; the update stops
when that text changes.

The file was not changed by us.

## What was changed for the generated code

The Swift code in the `Generated` folders under `Sources` is made from the description, so it is an adapted form of
it. It differs from the description where `profile.json` corrects it or renames a part. Where a correction says how
a reply is sent, it follows ElevenLabs' own client, https://github.com/elevenlabs/elevenlabs-python at commit
`dd5a38bf11cc691322a474df245dfa5c1625cd8c`, in `src/elevenlabs`.

| Correction | Source |
|---|---|
| `POST /v1/text-to-speech/{voice_id}/stream/with-timestamps` and `POST /v1/text-to-dialogue/stream/with-timestamps` answer with a line of JSON for each chunk, not with one JSON object | `text_to_speech/raw_client.py`, `text_to_dialogue/raw_client.py` |
| `POST /v1/convai/conversations/{conversation_id}/messages/stream` and `GET /v1/convai/conversations/{conversation_id}/turns/{turn_id}/events` answer with server-sent events | `conversational_ai/conversations/raw_client.py`, and the description's `x-fern-streaming` |
| `POST /v1/music/detailed/stream` has events that are JSON objects, not strings | the description's words on the reply |
| `POST /v1/music/detailed` answers with the bytes of its two parts | the description states them as one binary object |
| The `stream` calls that send audio give the bytes as they arrive | `x-fern-streaming`, and `iter_bytes` in the client |
| `state` of a speech history item is any JSON value: the description writes its schema as a list | the client reads it as any value |
| `DynamicVariablesConfig-Input` and `-Output`, which the description refers to and does not declare, are `DynamicVariablesConfig` | the description |
| `properties` beside a `$ref` in the speech and dialogue request bodies, which only hides a field from ElevenLabs' own generator, is left out | the description |

Names that are not the vendor's: the calls `convert`, `create`, `share` and `add` where the path alone would say
`update`. `x-lists` is no correction: it names the calls that list. The header `xi-api-key` is left out of the calls,
because the package's client sends it.
