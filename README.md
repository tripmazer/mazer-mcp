<p align="center">
  <a href="https://tripmazer.com/developers"><img src="assets/banner.jpg" alt="Mazer API: travel jobs, finished" width="100%"></a>
</p>

<h1 align="center">Mazer MCP server</h1>

<p align="center">
  <b>Travel jobs for AI agents, from <a href="https://tripmazer.com">TripMazer</a>.</b><br>
  Reels from trip videos, flights watched until they land, lounge briefs, booking documents,<br>
  phone calls to hotels and safety check-ins, as tools any MCP client can call.
</p>

<p align="center">
  <a href="https://registry.modelcontextprotocol.io/v0/servers?search=com.tripmazer/mazer"><img alt="Official MCP Registry: com.tripmazer/mazer" src="https://img.shields.io/badge/MCP%20Registry-com.tripmazer%2Fmazer-1f6feb?style=flat-square"></a>
  <img alt="Transport: Streamable HTTP" src="https://img.shields.io/badge/transport-Streamable%20HTTP-0b1b3a?style=flat-square">
  <img alt="Auth: OAuth 2.1 or API key" src="https://img.shields.io/badge/auth-OAuth%202.1%20%7C%20API%20key-b4532a?style=flat-square">
  <img alt="Tools: 15" src="https://img.shields.io/badge/tools-15-1f4e5f?style=flat-square">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-555?style=flat-square"></a>
</p>

<p align="center">
  <a href="#connect-in-a-minute">Connect</a> ·
  <a href="#tools">Tools</a> ·
  <a href="#how-a-job-works">How a job works</a> ·
  <a href="#test-and-live">Test and live</a> ·
  <a href="#before-an-agent-runs-these">Safety</a> ·
  <a href="https://docs.tripmazer.com/api/mcp">Docs</a>
</p>

---

```text
https://mcp.tripmazer.com/mcp
```

A hosted, remote MCP server. There is nothing to install or run: point your client at the address above, sign in or send an API key, and your agent can start real travel jobs and read what comes back.

- **Remote and stateless.** MCP over Streamable HTTP; every request is answered on its own.
- **Two ways in.** Sign in with a TripMazer account (OAuth 2.1 with PKCE and dynamic client registration), or send a Mazer API key as a bearer token.
- **Test mode first.** Test keys return samples and simulated trips and never charge, so an agent can learn the tools for free.
- **Paid per finished job.** Live jobs are charged to the account's prepaid credit only when they finish. New accounts get $5 of free credit.

## Connect in a minute

<details open>
<summary><b>Claude Code</b></summary>

```bash
claude mcp add --transport http mazer https://mcp.tripmazer.com/mcp
```

Then run `/mcp` and choose **Authenticate**. To use a key instead:

```bash
claude mcp add --transport http mazer https://mcp.tripmazer.com/mcp \
  --header "Authorization: Bearer $TRIPMAZER_KEY"
```
</details>

<details>
<summary><b>Claude (web and desktop)</b></summary>

Mazer is in Claude's connector directory: search for **Mazer**. Or open **Customize → Connectors**, add a custom connector, paste `https://mcp.tripmazer.com/mcp` and sign in to TripMazer when it asks.
</details>

<details>
<summary><b>ChatGPT</b></summary>

Mazer is published in ChatGPT as an app by Mazer Labs Private Limited: [open it in ChatGPT](https://chatgpt.com/plugins/plugin_asdk_app_6b03b3abca5c8191b01f8ab823bab743).
</details>

<details>
<summary><b>Cursor</b></summary>

`~/.cursor/mcp.json` or `.cursor/mcp.json` in a project ([example](examples/cursor.mcp.json)):

```json
{ "mcpServers": { "mazer": { "url": "https://mcp.tripmazer.com/mcp" } } }
```

Sign in when Cursor asks. To use a key instead, add `"headers": { "Authorization": "Bearer tm_test_…" }`.
</details>

<details>
<summary><b>VS Code</b></summary>

`.vscode/mcp.json` ([example](examples/vscode.mcp.json)):

```json
{ "servers": { "mazer": { "type": "http", "url": "https://mcp.tripmazer.com/mcp" } } }
```
</details>

<details>
<summary><b>Your own agent, over plain HTTP</b></summary>

Each POST is one JSON-RPC message, answered with JSON. With a test key from the [developer console](https://tripmazer.com/developers/console/keys) ([script](examples/list-tools.sh)):

```bash
curl -s https://mcp.tripmazer.com/mcp \
  -H "Authorization: Bearer $TRIPMAZER_KEY" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
```
</details>

## Tools

| | Tool | What it does |
| :-: | - | - |
| 🎬 | `reel_to_trip` | Every place in a travel video (Instagram reel, TikTok or YouTube), checked against the map, with coordinates |
| ✈️ | `watch_trip` | Watches a traveller's flights until they land: delays, gate changes, cancellations and diversions, with other ways there on a long delay. Flight numbers or pasted itinerary text in |
| 📍 | `trip_status` | A watched trip now: each flight's status, times, terminals, gates and belt, and what has happened so far |
| 🔀 | `find_options` | Other flights for a watched trip's flight, today and tomorrow, ranked by arrival, plus trains and buses within India |
| 🚆 | `route_india` | The fastest, cheapest and overnight ways between two Indian cities by train, bus and air, each with a booking link |
| 🌦️ | `weather_plan_b` | A day's plan against the forecast: stops that rain, heat or bad air would spoil are moved to a clear hour or swapped for an indoor place nearby |
| 🛋️ | `airport_brief` | The lounges a traveller's cards open at an airport, with each card's visit and spend rules from the banks' own lists |
| 🧾 | `booking_documents` | A branded e-ticket or hotel voucher PDF and a Google Wallet pass for a booking the traveller already has |
| 📞 | `call_business` | A real phone call to a hotel, restaurant, airline or tour operator with your questions; returns the answers and the transcript. It never books or pays |
| 🎞️ | `trip_reel` | A finished travel video from a trip's photos and clips, cut to music made for the trip, with titles, a route map and a caption ready to post |
| ✍️ | `trip_story` | A travel story, ready to post, from an itinerary, photo links and the traveller's own words. It never invents places or people |
| 🎧 | `audio_guide` | Narrated chapters for a place or a trip, grounded in Wikipedia and Google Places, as a private podcast feed and MP3 links |
| 🛟 | `check_on_me` | A traveller's safety timer: if they don't answer when it's due, the contacts who opted in are told |
| 🔔 | `checkin_status` | A check-in now: armed, prompted, alerted, fine or cancelled, and who has linked a chat |
| 🧭 | `job_status` | Any job by its id: its status, and its result once it has finished |

More jobs join as they go live. Full inputs for every tool are in the [docs](https://docs.tripmazer.com/api/mcp).

## Try asking

> *"Here's a reel from Hoi An. Pull out every place in it and put them on a three-day plan."*

> *"Watch EK 501 on 22 January and tell me what to do if it's delayed."*

> *"Which lounges does my HDFC Infinia open at Bengaluru T2?"*

> *"Call the hotel and ask if they can hold our room until midnight."*

> *"Set a check-on-me timer for 9 pm and tell my sister if I don't answer."*

## How a job works

Every job tool, and `job_status`, answers in one shape:

```json
{
  "job_id": "job_…",
  "kind": "trip_reel",
  "status": "succeeded",
  "result": { "…": "what the job made" },
  "error": null
}
```

| `status` | Meaning |
| - | - |
| `queued`, `running` | Still working. Check again with `job_status` in a minute |
| `succeeded` | `result` holds what the job made. Live jobs also say what was `charged` |
| `failed` | `error` says why, and nothing was charged |

Long jobs, such as `trip_reel` and `audio_guide`, return a job id at once and take a few minutes; check them with `job_status`.

## Test and live

| | Test key (`tm_test_…`) | Live key |
| - | - | - |
| Cost | Free | Charged per finished job, from prepaid credit |
| Results | Samples and simulated trips | Real results |
| `call_business` | Never dials; returns a sample call | Places a real call, charged by the minute when answered |
| `check_on_me` | Runs for real, messages marked as a test | Runs for real |

Keys, credit, daily spend caps and the request log live in the [developer console](https://tripmazer.com/developers/console). Prices for each job are on [tripmazer.com/developers](https://tripmazer.com/developers).

## Before an agent runs these

- **Start with a test key.** An agent can learn every tool without spending anything.
- **Set a daily spend cap** on a live key before an agent uses it. A sign-in sets its own daily limit. Past the cap, new jobs get `402 daily_cap_reached` until midnight UTC.
- **Limits.** Up to 120 requests a minute per key; each request body under 64 KB.
- **Three tools act in the real world:** `call_business` places a phone call, `check_on_me` messages people who opted in, and `watch_trip` can email the traveller about changes. The server marks these as actions that can't be undone, so most clients ask you before running one.

### What a sign-in can and can't do

- **It can** run Mazer jobs on the account you choose, and see that account's jobs, trips and check-ins.
- **It can't** see your keys, add credit or change settings.
- Only an owner or admin of the account can connect an app, and you can disconnect it any time under **API keys → Connected apps** in the [console](https://tripmazer.com/developers/console/keys). It stops at once.

## Also in this repo

| File | What it is |
| - | - |
| [`server.json`](server.json) | The listing in the [official MCP Registry](https://registry.modelcontextprotocol.io/v0/servers?search=com.tripmazer/mazer) as `com.tripmazer/mazer` |
| [`examples/`](examples) | Client configs for Cursor and VS Code, and a `tools/list` call over plain HTTP |

The server itself is hosted and run by TripMazer; this repo holds its public description and examples.

## Links

[Developers](https://tripmazer.com/developers) · [Documentation](https://docs.tripmazer.com/api/mcp) · [Quickstart](https://docs.tripmazer.com/api/quickstart) · [Developer console](https://tripmazer.com/developers/console) · [Mazer Builder for Claude Code](https://github.com/tripmazer/mazer-builder) · [Privacy](https://tripmazer.com/legal/privacy) · [Terms](https://tripmazer.com/legal/terms) · [Support](https://tripmazer.com/contact)

<sub>Made by <a href="https://tripmazer.com">TripMazer</a>, Mazer Labs Private Limited.</sub>
