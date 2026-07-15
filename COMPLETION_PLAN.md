# MATNET — MATLAB Network Simulator: Completion Plan

A self-contained, event-driven wireless network simulator written in pure MATLAB
for research (UAV swarms, MANET/OLSR routing, clustering). This document records
the current architecture, the incomplete/broken files, and a staged plan to
finish the simulator.

Author: Immanuel Manohar (idmanohar@crimson.ua.edu)

---

## 1. Architecture overview

The simulator is built around a **discrete-event engine** driven by a single
`event_log` matrix. Layers:

```
  Mobility layer        generatemobility.m -> {brownianswarm, brownianswarm_nocollision, Swarming_nocollision}
        |                 produces  paths[node, time_index, dim]  sampled at fs Hz over T seconds
        v
  Node layer            nnode (base handle class)  ->  nnode_olsr (OLSR routing state)
        |                 nodes(i): ipaddress, MAC_address, path_mobility, antenna, buffer, status
        v
  Packet layer          UDP_packet -> IP_packet -> OLSR_packet -> OLSR_hello_packet
        |
        v
  Event engine          event_log_model.m defines the event schema; a main loop (MISSING)
        |                 pops the earliest future event and dispatches by "action" code:
        |                   1 = receive, 2 = transmission opportunity, 3 = broadcast,
        |                   4 = forward, 5 = toggle Rx/Tx status
        v
  Event handlers        send_packet, broadcast_net, transmission_opportunity,
                        sense_channel, sendOLSRhello, send_data, find_neighbors,
                        calculate_distance
  Clustering (aux)      centroidal_voronoi_*_simulation.m  (standalone k-means/Voronoi demos)
```

Global state used across handlers: `paths`, `mobility_t`, `nodes`, `packets`,
`packet_count`, `event_log`, `event_count`, `time`.

Event matrix row format: `[time, event_id, action, node, packet_id/toggle_status]`.

### What already works
- Mobility models (`brownianswarm`, `brownianswarm_nocollision`, `Swarming_nocollision`)
  and the `generatemobility` dispatcher produce valid `paths` and optional video.
- Packet class hierarchy compiles and models the OLSR/IP/UDP headers.
- Clustering demos (`centroidal_voronoi_*`) run standalone.
- Validators `mustBeInRange`, `mustBeValidIP` and helper `determine_size`.

### The core gap
There is **no main event loop**. `event_log_model.m` documents the schema and
`initialization.m` sets up mobility + parameters, but nothing pops/dispatches
events. The handlers exist but are wired together inconsistently (naming/case
mismatches, undefined variables). No routing logic (MPR selection, TC flooding,
routing-table computation) is implemented yet — only the OLSR data structures.

---

## 2. Incomplete / broken files (found)

| File | Problem | Severity |
|---|---|---|
| `node.m` | Broken abstract stub of class `nnode` — unclosed `if`, stray `a`, missing `end`s. **Duplicates the class name in `nnode.m`**, so it shadows/collides on the path. | Critical — remove or rename |
| `initialization.m` | Main script, but node setup and the entire event loop are commented out / absent. | Critical |
| `send_data.m` | Empty function body — the top-level "send application data" entry point is unimplemented. | Critical |
| `Setup_nodes_OLSR.m` | `nnode_OLSR()` wrong case (class is `nnode_olsr`); duplicate `global time`; stray `bps` text (line 16); `event_log` seeded with `time+100000` (huge/never-fires); signature `(nodes_n,paths,time)` but body redeclares `global time`. | High |
| `broadcast_net.m` | `nodes.node_status` / `nodes.Antenna_Capacity` / `nodes.MAC_Address` return comma-lists (need `[nodes.x]`); `MAC_Address` wrong case; `locations_2` reads `id` instead of `id+1`; `packet.Size` should be `pkt.Size`; `dest_node_cap` assigned from address. | High |
| `send_packet.m` | `Antenna_capacity` wrong case (`Antenna_Capacity`); `nodes(node_ip==destination_ip)` is an invalid row-vector match; `nodes(send_node).packet_buffer` wrong property (`Packets_buffered`); duplex/status transition never scheduled as a toggle event. | High |
| `transmission_opportunity.m` | `packet_id` used but never defined before `send_packet` call; `trans_time` accumulates `time_done` (absolute) instead of a delta. | High |
| `sense_channel.m` | `nodes(neighbors).node_status` (neighbors is logical) returns comma-list, not array; `status_change_time` not populated anywhere. | Medium |
| `nnode_olsr.m` | `receivepkt(pkt)` signature missing `a`; constructor empty; `createpackets` sets `pkt.originator_ip` (lowercase) vs property `Originator_ip`; validity-time not stored. | Medium |
| `nnode.m` | `print_specs` references non-existent `physical_address` (is `MAC_address`); `createpacket`/`readpacket`/`forwardpacket` are non-`a` stubs / empty. | Medium |
| `OLSR_hello_packet.m` | `a.Message_Type` vs property `Messgae_type` (typo mismatch); `a.Vtime_a/b` vs `VTime_a/b` case mismatch; loads both `OLSR_parameters.mat` and `OLSR_Parameters.mat`. | Medium |
| `secstovtime.m` | Uses `b` before it is defined; wrong inverted formula; no valid `[a,b]` output; stray trailing line. | Medium |
| `generatemobility_v2.m` | `clear all` inside a function; hardcodes params and ignores its own arguments; internal function name (`generatemobility`) ≠ filename. Effectively dead/duplicate. | Low — delete or fix |
| `mustBeValidIP.m` | Only checks length 4, not octet range 0–255. | Low |
| Stray artifacts | `brownianswarm.asv`, `generatemobility_v2.asv`, `Notes/*.lyx~` are editor autosaves; `net_parameters.mat` vs `network_parameters.mat` two overlapping param files. | Low — housekeeping |

---

## 3. Completion plan (staged)

### Stage 0 — Repo hygiene (fast)
- Remove/rename `node.m` (resolve the duplicate `nnode` class). Keep `nnode.m`.
- Delete editor autosaves (`*.asv`, `*.lyx~`). Add a `.gitignore` for `*.asv *.avi *.mat~`.
- Consolidate parameters: pick one of `net_parameters.mat` / `network_parameters.mat`
  (regenerate from a single `*_parameters.m` script) and update all `load` calls.
- Standardize the OLSR params filename case (`OLSR_parameters.mat`).
- Add a top-level `README.md` documenting how to run.

### Stage 1 — Fix the class + packet layer (compiles & consistent)
- `nnode.m`: fix `print_specs` (use `MAC_address`), give `createpacket/readpacket/forwardpacket`
  a proper `obj` first arg or make them functions.
- `nnode_olsr.m`: fix `receivepkt(a,pkt)`; make `createpackets` a method with `obj`;
  fix `Originator_ip` casing; store validity time.
- `OLSR_packet.m` / `OLSR_hello_packet.m`: unify field names (`Messgae_type`,
  `VTime_a`, `VTime_b`) — fix all references. Decide whether to correct the
  `Messgae_type` typo project-wide (recommended) with a find/replace.
- `mustBeValidIP.m`: add 0–255 octet-range check.
- `secstovtime.m`: rewrite as a correct inverse of `vtimetosecs` returning `[a,b]`.

### Stage 2 — Node setup
- Rewrite `Setup_nodes_OLSR.m`: correct constructor case, drop stray `bps`,
  remove duplicate globals, seed the initial per-node "toggle status" and first
  "hello" events at sane times (t≈0 + jitter, not +100000), attach `path_mobility`.

### Stage 3 — Event engine (the missing core)
- Add `run_simulation.m` (main loop):
  1. Sort/scan `event_log` for the minimum future `time` ≥ `time`.
  2. Advance global `time`; move the row to an `event_history`.
  3. `switch action`: 1→`receive_packet`, 2→`transmission_opportunity`,
     3→`broadcast_net`, 4→`forward_packet`, 5→`toggle_node_status`.
  4. Loop until no future events or `time > T`.
- Implement the missing handlers: `receive_packet.m` (buffer insert, dedup,
  hand to routing), `forward_packet.m`, `toggle_node_status.m` (sets
  `node_status` + `status_change_time`).
- Fix `send_packet.m`, `broadcast_net.m`, `transmission_opportunity.m`,
  `sense_channel.m` per the bug table so they interoperate through the loop.
- Implement `send_data.m`: fragment app data into `IP_packet`s, enqueue into the
  source node buffer, and post a transmission-opportunity event.

### Stage 4 — OLSR routing logic
- Neighbor discovery from HELLO (populate `nieghbor_set`, `Link_set`, symmetric links).
- 2-hop neighbor set + MPR selection (RFC 3626 heuristic).
- TC message generation/flooding via MPRs; populate `Topology_info`.
- Shortest-path routing-table computation (Dijkstra over the topology set).
- Duplicate-set handling and validity-time expiry using `vtimetosecs`.

### Stage 5 — Metrics, validation, packaging
- Collect stats from `pkt.Creation_time` timestamps: end-to-end delay, PDR,
  hop count, throughput, control overhead.
- A small `run_example.m` end-to-end demo + expected-output figures.
- Optional: unit tests (`matlab.unittest`) for validators, `vtime` round-trip,
  distance, neighbor detection, and one full tiny scenario.
- `README.md` with quick-start; keep `LICENSE`.

---

## 4. Suggested run order once complete

```matlab
network_parameters;                 % (re)generate params .mat
OLSR_parameters;
initialization;                     % builds paths + loads params + event model
nodes = Setup_nodes_OLSR(nodes_n, paths, mobility_t);
run_simulation(T);                  % main event loop  (to be added)
```
