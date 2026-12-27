# VISR Jammer · Mission maker guide

Use one Eden module to interfere with motion tracking, squad telemetry and radio reception in any combination. For a mission where the squad can still talk while its HUD goes dark, leave **Jam TRE radio comms** unchecked.

## Place a field

1. Run the same 62nd STB Armory, TCP and CBA build on the server and clients. Load ACE and TRE for the command features. The radio controls require TRE with its jamming API and the Armory VISR/TRE compatibility addon. This guide targets TRE 1.1.1.4.
2. In Eden, select **Systems → Effects → VISR Jammer**. Place it at the centre of the interference and give it the variable name `jam1`. For a permanent field, leave it unsynchronized.
3. Open the module attributes and select the effects below. Use the **VISR Jammer** alone. Placing a separate TRE Radio Jammer at the same location adds another independent transmitter.
4. For voice interference, enable jamming in the server's TRE addon options. Check the frequencies assigned by the mission, especially if it uses custom radio presets.

| Desired effect | Jam motion tracker | Jam telemetry and HUD orders | Jam TRE radio comms |
| --- | --- | --- | --- |
| Default VISR blackout | On | On | Off |
| Squad link only | Off | On | Off |
| Motion tracker only | On | Off | Off |
| Radio interference only | Off | Off | On |
| Disrupt voice and orders, keep tracker | Off | On | On |
| All three | On | On | On |

The field affects all sides. Separate modules can overlap. Switching off one source leaves the others in effect.

## Set the coverage

**VISR radius (m)** defaults to 100. The motion tracker and tactical link cut out inside a sphere around the module, including the boundary. Height counts. Walls and terrain do not shield these effects. Set the radius to zero to disable both VISR effects while keeping the radio option available.

**TRE radio comms** uses TRE's receiver-side propagation. A receiver outside the VISR sphere can still hear interference. A strong nearby sender may remain audible inside it. Test from the listener's position. Terrain, antenna position, transmitter strength and TRE server settings all matter.

| Radio attribute | Starting value | How to tune it |
| --- | --- | --- |
| TRE power (W) | 35 | Range 1–100000. Start low and increase in steps. A wider band spreads the same power over more channels. |
| TRE lower frequency (MHz) | 400 | Lowest affected frequency, from 1 to 10000 MHz. |
| TRE upper frequency (MHz) | 401 | Highest affected frequency. Set both ends to the same frequency for a narrow target. |

The default band covers the four stock TRE 888S presets. The first preset uses 400.00 MHz for channel 1, 400.01 for channel 2 and so on through 400.15 for channel 16. To target just squad channel 2 on that preset, start with both fields at **400.01** and check adjacent channels in game. Any radio listening in the affected band can pick up interference, including a PRC. Test platoon, corpsman and JTAC nets separately if they must stay clear.

## Make the jammer an objective

Place a destructible object beside the module and name the object `jamTower`. The object is scenery until you connect its destruction to the field. Create a **Server Only** trigger, set activation to **None**, and leave **Repeatable** off. Use this condition.

```sqf
!alive jamTower
```

Put this in **On Activation**.

```sqf
jam1 setVariable ["STB_Visr_enabled",false,true];
```

This disables every selected effect from that module and publishes the change to clients. For a power restoration trigger, use the following.

```sqf
jam1 setVariable ["STB_Visr_enabled",true,true];
```

For a field that starts unpowered, put the first command inside `if (isServer) then { ... };` in the module's Init field, replacing `jam1` with `this`. Leave the module unsynchronized when using the switch. The server checks it every quarter second. Allow extra time for TRE's cached receiver calculations.

## What the squad sees

- **JAMMED** means external interference. An affected tracker shuts off. An affected tactical link stops squad telemetry, ready checks, HUD commands and the 888S diagnostic. Previously received remote telemetry can take six seconds to expire. Reboot cannot bypass a field.
- **OFFLINE** with a countdown means an electronic fault. Wait or finish a four-second VISR reboot. A new hit during startup can leave a new fault.
- **DEGRADED** on the tracker means real contacts remain visible alongside HUD-colored glitches and occasional false contacts. False contacts use TCP's unknown-contact color and only appear on the tracker. Disable **Degraded tracker false contacts** under **62nd STB - VISR → Helmet damage** to keep just the glitches. A degraded tactical link interrupts squad traffic.
- **STANDBY** can indicate manual degraded mode. Exit that mode to restore available systems.

Use **ACE Self Interaction → VISR → Reboot VISR** to clear degraded systems and timed outages together. The four-second restart works in the field without a repair station or replacement helmet. Simply toggling the HUD does not clear faults. A new hit during startup can affect the same subsystem again. Inside an active jammer the interference remains until you leave the field or the source switches off.

## Before the operation

In Eden, walk across the field boundary and check **ACE Self Interaction → VISR → System diagnostics**. Test the tower trigger. For voice, use two players and compare an in-band channel with a clear control frequency. Test a late join and check the server RPT for `62nd VISR | TRE jammer` when radio interference is enabled. If a field persists, check for overlapping modules. See the [full test checklist](testing/visr.md#combined-tre-and-visr-test).
