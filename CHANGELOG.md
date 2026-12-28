# Changelog

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and versions follow [SemVer](https://semver.org/).

## [2.0.19] - 2026-12-29
> **Updated files.** The files of 2.0.19 were replaced on 29 December 2026 with a third build that has the fixes below. The version number is the same, so Hido will not offer it to you: if you installed 2.0.19 before, download it again and install it over the one you have. Your subscriptions and settings stay.

### Third build
- Signing in again after a sign-in has expired works, and takes you back to the same subscription instead of saying it is already added. The message that a sign-in has expired has a "Sign in again" button.
- Opening a quick connect link for the account you already use no longer signs you out of it.
- A provider that moved to another address is followed there. Your password and sign-in are never passed on to a different site.
- A page from a provider's firewall is no longer taken for an expired sign-in, and when a provider refuses, its own words are shown.
- Updating all subscriptions goes on when one of them fails, and automatic updates go on after the clock of the device was wrong for a while.
- **Changed:** an `https://` proxy link now has its certificate checked. If your proxy uses a self-signed certificate, add `allowInsecure=1` to the link, or its fingerprint as `pcs=`.
- Shared links keep more of a server's settings, and a server that a link cannot fully describe is not shared as a broken one.
- Rule data (GeoIP, GeoSite, ASN) is checked before it replaces the file in use, so a broken download changes nothing, and replacing it while connected no longer risks stopping the VPN.
- More of the notes that providers put among their servers in Vietnamese, such as the expiry date or contact lines, are no longer taken for servers.
- Windows: when a network answers a name lookup with a false address, Hido drops that address as it does on the other systems.
- The external controller, if you turned it on, always uses the latest address and password.

### Second build
- Servers reached by name connect with more DNS settings that providers write, among them DNS rules that depend on rule sets, and a DNS server that answers with nothing no longer hides the one that knows the address.
- The VPN keeps your latest mode, IPv6 and log level when the system restarts it without opening the app.
- Opening Hido while connected no longer turns the VPN off when the saved configuration fails to load.
- iPhone: the VPN uses much less memory when many connections open and close.
- Android: the VPN comes back after Hido itself is updated.
- Windows: after an install or update Hido opens as you, not as administrator.
- Linux: starting again after Hido was killed in TUN mode clears the network rules it left.
- Computers: Hido says when the system itself holds the proxy port, instead of blaming another app.
- Logs: the level you choose now decides what is recorded, and the sites you visit stay out of problem reports.
- Servers: a list still being downloaded says so, and searching in two columns leaves no gaps.
- iPad: the Back button and titles stay clear of the window buttons, and the share sheet opens where it should.
- Screen readers read every button that is only an icon.

### New
- A new, simpler look on every platform: plain rows, one button that turns the VPN on or off, and the server in use on Home. The app follows your device's light or dark appearance.
- One plain server list: Automatic (fastest) on top, then the servers of your subscription. Groups such as GLOBAL, DIRECT and REJECT are gone from it. A subscription with its own routing groups has them in Settings > Advanced > Routing groups.
- Report a problem, in Logs: read the whole report first, then send, copy or export it. Hido sends nothing by itself.
- Servers with an IPv4 address work on networks that only have IPv6.
- More links are read: Shadowrocket links, SIP008 lists, WireGuard links, and lists that are not neatly written. Hido says how many servers were left out, and why.

### Improved
- A subscription that turns DNS on but names no DNS servers now uses Cloudflare and Google. Before, the core filled in Chinese ones by itself. Servers your provider wrote are kept.
- Networks that block or fake name lookups: signing in, finding a provider's code, updating a subscription and connecting to servers all have another way to find the address.
- After a change of network the next server is looked for at once.
- A server that stops answering is left within seconds, and the next address of a server is tried after one second of silence.
- Computers: the VPN comes back by itself if its engine stops, and connects even when another app holds the default port.
- A damaged or empty saved subscription is downloaded again by itself, a slow network no longer cuts the download, and one larger than 32 MB is refused.
- A subscription that is cut off or cannot be loaded no longer replaces the one that works.
- Errors are told in plain words, with a short code for support, in your language.
- Certificate errors ask you to check the date and time of the device.
- Screen readers find the side menu on computers and TVs.

### Privacy
- Copied and exported logs hide server names, addresses, links and accounts, and the app no longer writes to the system's log.
- Servers and rule links are stored encrypted, the ones you add yourself included.
- iPhone: opening or exporting a config, a backup or a log no longer leaves a copy inside the app.

### Fixed
- iPhone: Hido says when the VPN cannot come up, and why, instead of showing it as on. Opening it in dark mode no longer flashes white.
- Hido shows itself off when another VPN app is turned on.
- Downloads and calls no longer drop when Wi-Fi adds an IPv6 address.
- Android: the VPN comes back by itself after the system closes Hido, and a tap on the quick tile is no longer lost while Hido is opening.
- macOS: your own proxy settings come back after you disconnect, DNS stays right after a network change, names no longer go to AliDNS if Hido stops unexpectedly in TUN mode, and Hido tells you when macOS refuses the system proxy.
- Changing the proxy port to the next number no longer stops the proxy.
- iPhone: testing the delay of a long list of AnyTLS servers no longer leaves a connection open to each of them, which took much of the little memory a VPN gets there.
- Quick connect loads a new subscription once instead of twice.
- Automatic updates of subscriptions go on after one of them fails.

## [2.0.18] - 2026-12-25
### Fixed
- Delay tests now go through the proxy by default, so the number shown means the server really works. Before, TUIC and Hysteria2 servers were only pinged: a dead server could show a good number, and a working server that ignores pings showed as failed.
- "Fastest" and Quick connect always choose by a test through the proxy, so they no longer land on a server that carries nothing.
- Testing a long list no longer keeps a connection open to every TUIC and Hysteria2 server for half a minute. On an iPhone, where a VPN gets little memory, that matters most.

### Improved
- Logs say why a delay test failed: the name lookup, the handshake or the server. Server addresses and passwords are never written.
- iOS: exported logs also show when the VPN started and stopped, why it stopped, and its memory use.

### Changed
- If you had picked TCP as the delay test, pick it again in Settings > Advanced: the old choice cannot be told apart from the old default. A choice of ICMP is kept.

## [2.0.17] - 2026-12-23
### New
- A redesigned look: one server list, cards that are easier to tell apart, clearer small text, and the plan's usage bar on the account card. Off, connecting and connected are now easy to tell from each other.
- Lighter: the app does far less work while it sits connected, and when you switch tabs or search servers.

### Improved
- After switching between Wi-Fi, cable and mobile data, or waking the device, Hysteria2, TUIC, AnyTLS, WireGuard, gRPC and XHTTP servers reconnect much sooner instead of hanging.
- More servers from providers connect: Hysteria2, TUIC and AnyTLS links keep every setting they carry, and their certificates are checked unless the provider turned that off.
- One bad server no longer takes down the whole list: only that server is blocked.
- Desktop: Hido tells you when TUN could not be created, or when another app holds the proxy port, instead of showing a connection that carries nothing.
- Windows and Linux: your own proxy settings are put back when Hido stops.

### Fixed
- Privacy: when a provider's server list held a bad entry or had not loaded yet, traffic could leave outside the VPN. It is now blocked until a server is ready.
- iOS: the VPN could stay off after a VPN setting was changed, or when it was turned off and on right away.
- Android: Hido follows the network the system really uses, and settings changed while the VPN is starting are applied.
- macOS: TUN, IPv6 and mode switches made while a configuration was being applied are kept.
- Linux: TUN comes back after a changed setting and works where new interfaces refuse IPv6.
- A provider's notice, such as the traffic left, is no longer shown or picked as your server.

## [2.0.16] - 2026-12-12
### New
- Sign-up captcha inside the app: when your provider's panel asks for a captcha (Google reCAPTCHA or Cloudflare Turnstile), it opens in Hido instead of sending you to the website (iOS, Android, macOS).
- Location (Smart mode) now offers Russia and China only. The first suggestion follows your phone's region: China in China, Russia everywhere else. A country an older version stored that is no longer offered moves to Russia.

### Improved
- Windows: Hido always installs into Program Files, and the TUN helper service only runs from there. Updating an install from another folder puts Hido into Program Files, a stray helper service pointing elsewhere is removed, and the app tells you when it is not in Program Files.
- Desktop: auto-connect at launch waits up to 10 seconds for the network.
- Desktop: a core that does not stop when asked is closed for good.
- Core: IPv6 routes in TUN mode (sing-tun 0.4.30); Hysteria2 IPv6 links with port hopping are kept; ECH on WebSocket keeps its own ALPN.

### Fixed
- Core: DIRECT UDP no longer loops back on itself when source ports collide.
- Core: Auto no longer switches servers when a large delay wraps past the tolerance.
- Core: a race when clearing the fake-IP cache, and DNS cache TTLs that could underflow.
- Store builds: Support and Delete account no longer open the purchase page.

## [2.0.15] - 2026-12-10
### New
- Quick connect reads a provider's sealed link or QR code (`hido://connect?s=…`): it sets up your plan and connects, and the subscription token cannot be read out of it. Older links still work; a link from a newer format asks you to update Hido.
- Quick connect picks a server within seconds instead of waiting for every server to be tested.
- Search and sort servers in the list, with a button to pick the fastest.
- A button to update your configuration, right beside Test latency.
- macOS: Hido updates itself, and checks the update's signature before installing it.

### Improved
- Servers with several addresses (MosVPN): a dead address is dropped sooner, and Hido goes back to the address ahead as soon as it answers again, so less traffic stays on backup routes.
- Lighter on the battery: less background work while idle.
- Smoother motion, and clearer notices on the Home screen.

### Fixed
- An expired plan now says so, instead of saying there are no servers.
- Hotspot sharing, and setup links read from a QR code.
- Core: oversized WebSocket control frames are refused; Auto keeps testing after a provider refresh; the DNS fallback gets its own timeout.
- Linux: the privileged Helper runs on fewer threads.

## [2.0.14] - 2026-12-05
### New
- Servers with several entry addresses (MosVPN) are shown as one server. If the address in use goes down, Hido switches to the next one by itself: within seconds when it is unreachable, within a minute when it stops answering.
- Providers can limit how many accounts or devices use their code. Signing in with a full code is refused with a clear message; people already signed in keep working.
- After you sign in, Hido tells you when your account has reached its device limit. A device the provider signed out to make room is told how long to wait before signing in again.
- Updated routing data (2026-12-05): many more Russian sites are recognised by region rules (78 → 1,185 domains).
- Windows: the installer also runs on Windows on ARM (system proxy only; TUN mode is not available there yet).
- Core: TUIC applies ECH options.

### Fixed
- IPv6 traffic no longer leaks outside the VPN when the IPv6 option is off (iOS, macOS, Windows, Linux).
- All traffic mode no longer starts on DIRECT for a profile where no server was picked; it uses the profile's server list.
- Android: "Let apps opt out of the VPN" is now off by default and is turned off once on update, so apps cannot route around the tunnel. You can turn it back on under Settings → Advanced.
- Dialogs with a text field stay usable on a phone in landscape with the keyboard open.
- Home shows your account number once, under the connect button.

## [2.0.13] - 2026-12-03
### New
- Your provider account ID is shown on Home under the connect button and on the Account page, with a copy button (panels that report it, such as MosVPN).
- Core updated with the latest mihomo fixes: DNS recovers after a network change, better sniffing, rules written in capitals match, no crash on Hysteria v1 or on devices with a wrong clock.
- Better battery life on iOS and Android: idle connections are checked less often and the core gives memory back when the VPN goes idle.
- Linux (experimental): you are told when a package upgrade has replaced the running app.

### Fixed
- Hysteria2 and TUIC connections to servers that were only tested are closed after 30 seconds without traffic: less memory and battery (iOS: peak 44 → 33 MB).
- Changing the proxy mode closes open connections, so they follow the new mode right away.
- iOS: the tunnel resets once per real network change (Wi‑Fi ↔ mobile data), not on every small change.
- ICMP delay: servers on IPv6 can be measured, and a device that cannot ping a server falls back to TCP instead of marking it broken.
- Disconnecting and connecting again reopens every local port the app needs.
- Windows: "Remove user data" on uninstall now removes the app's real data folder.
- macOS: the menu bar stops updating while the screen is off, saving CPU.

## [2.0.11] - 2026-12-02
### New
- Choose how a server's delay is measured: through the proxy (default), TCP or ICMP to the server — Settings → Advanced. Windows offers proxy and TCP.
- Support shows the provider's Telegram and Zalo; the "External link" dialog no longer prints the website address.
- Sign in with accounts whose address is not a standard email (for example `name@provider`).

### Fixed
- An expired provider sign-in no longer removes your servers; just sign in again. Network errors or a provider's temporary errors no longer sign you out.
- A device signed out because the account reached its device limit is told why, and the sign-out completes cleanly.
- Core: a profile with IP-ASN rules is no longer rejected while the ASN data is missing; a damaged data file no longer stops the core; routing data downloads go direct instead of through the VPN.
- The core uses far less memory with GEOSITE rules (for example 44 → 12 MB with the GFW list).
- Smaller packages: the ASN data is no longer bundled and is downloaded only when a profile needs it.

## [2.0.10] - 2026-11-28
### New
- Core updated to the mihomo used by FlClash 0.9.5.
- WireGuard, Hysteria2 and TUIC reconnect after a network change (Wi‑Fi ↔ mobile data, another Wi‑Fi).
- Android: the `.apk` files are about 7 MB smaller; the Google Play build takes less storage.

### Fixed
- Android (vivo, OPPO, realme, iQOO): the "Apps using VPN" page is no longer empty — the app asks for permission to list apps and, if refused, explains why with a button to Settings.
- The default DNS is now international DNS for more reliable server lookups; restoring an older backup applies these changes too.
- The default bypass list no longer catches the public ranges 172.2.x and 172.200–255.x; Windows' connectivity-check host names (msftncsi) are spelled correctly.
- Subscription updates: expiry sent in milliseconds is read correctly, the known data usage is kept when the provider omits it, and no partial download is left in the temp folder.
- Share-link passwords with special characters are read correctly; HTTPUpgrade links are shared with the right type.
- The last day of a plan counts down in hours and minutes.
- Desktop: the core starts again after hanging during launch; TUN permission is asked before a restart applies it.
- macOS: the right network service is found (en10 is no longer taken for en1).
- Windows: the copied proxy environment command works in PowerShell.
- Logs no longer contain the subscription link or the helper's session id.
- Linux (experimental): the AppImage starts at login correctly and gives the system proxy back on exit; GNOME/KDE read the bypass list correctly.

## [2.0.9] - 2026-11-22
### Fixed
- A subscription update no longer wipes your servers: when the provider returns an empty or server-less response, the app keeps the current servers and tries again later.
- When the core stops unexpectedly, the connect button says "Core stopped" with the reason; tap to restart and reconnect. The system proxy is removed at once so the device keeps its connection.
- Android: clear reasons when the VPN cannot start (no VPN permission, or another app set as always-on VPN); connections opened before the VPN is ready are protected.
- Windows: the installer only stops Hido processes inside its install folder.
- A proxy port set to 0 is changed to a usable port and you are told; the proxy port opens even without a profile.
- An update without a file for your device opens the download page instead of failing.
- The root certificate bundle is embedded in the core again on every platform.
- The app recovers when the device clock is set back; adding a profile no longer fails then.

## [2.0.8] - 2026-11-11
### Fixed
- macOS, Windows: if the app was killed while connected, the system proxy could stay pointed at Hido and the device lost its connection. Reopening the app now removes that proxy; proxies set by other software are left alone.
- Android: a clear message when the device has no VPN permission dialog, instead of silently not connecting.

### New
- Android TV: installable from the `.apk`, fully usable with the remote, a layout that fits TV screens, and links shown as QR codes to scan with a phone.

## [2.0.7] - 2026-11-09
### Fixed
- While connected, calls to the provider account, the provider code lookup and subscription updates go direct, not through the VPN server: the Account page, Refresh and Update work in both Smart and All modes, and the provider sees the device's real IP.
- The direct port listens only on the device (127.0.0.1) and requires its own password, encrypted on the device.

## [2.0.6] - 2026-11-09
### New
- The service check page was redone: an international services group and an AI services group, a "Check now" button, and the region each service answers from.
- New Account page: a table on desktop (plan, expiry, data usage with a progress bar, actions as tiles); on phones one large usage card with the days left. Unlimited plans show "∞".
- Proper Sign out / Delete account icons (Sign out used to be a trash can).

### Security
- Subscription links and provider sessions are encrypted on the device (added to the encrypted server profiles from 2.0.5).
- macOS: the core only serves the signed Hido app; the core's code is obfuscated in desktop releases.

### Fixed
- Desktop: the mode (provider code / no code) is remembered after reopening the app.
- Long provider and plan names are no longer cut off on phones.

## [2.0.5] - 2026-11-09
### First release on GitHub
- Android `.apk` per architecture: arm64-v8a, armeabi-v7a, x86_64 (Android 7.0+).
- macOS `.dmg` for Apple Silicon (macOS 12+), Developer ID signed and notarized by Apple.
- Windows x64: `.exe` installer and portable `.zip`.
- Sign in with a provider code (for example `mosvpn`) or the provider's domain.
- The provider account inside the app: plan, expiry, data usage, device management.
- First launch picks language, appearance and country — local sites go direct (not through the VPN) by default.
- Provider server profiles are encrypted on the device; Android does not allow app data backups.
- System Proxy and TUN modes, automatic fastest-server selection.
- In-app updates (Android, Windows installer) with SHA-256 verification.

[2.0.11]: https://github.com/hidovpn/hido/releases/tag/v2.0.11
[2.0.10]: https://github.com/hidovpn/hido/releases/tag/v2.0.10
[2.0.9]: https://github.com/hidovpn/hido/releases/tag/v2.0.9
[2.0.8]: https://github.com/hidovpn/hido/releases/tag/v2.0.8
[2.0.7]: https://github.com/hidovpn/hido/releases/tag/v2.0.7
[2.0.6]: https://github.com/hidovpn/hido/releases/tag/v2.0.6
[2.0.5]: https://github.com/hidovpn/hido/releases/tag/v2.0.5
