# Changelog

## Unreleased

- Applications can wait for a page to finish navigating with a configurable timeout. Example 058 waits for the Chromium Snapshots list to load, then saves a PNG and opens it in the default image viewer.

- Applications can register CSS for new documents and unregister the style by ID. Example 057 shows the effect after reloading the current page or navigating to another page.

- Example 056 opens XLS and XLSX workbooks offline, edits cells in the selected worksheet and saves a separate copy in the original format.

- Applications can clear selected browsing data across a WebView2 profile, optionally for a UTC time range. Example 055 shows the operation result and remaining data at two origins.

- Applications can read navigation IDs, kinds and request headers when a page or frame starts navigating. Example 054 shows the data in the operation log.

- Fixed a crash when leaving a page containing a tracked iframe.

- Applications can receive native notifications when WebView2 changes its address or zoom, or gains or loses focus. Example 053 logs all four events.

- Applications can inspect WebView2 context-menu requests, suppress the menu for a request or add a custom command. Example 052 demonstrates copying a link address from the native menu.

- Added native WebView2 process-failure notifications and failure-report directory readback. Example 051 shows how to diagnose a renderer failure and restore the demo page.

- Applications can now provide credentials, cancel, or defer native HTTP authentication requests. Example 050 demonstrates automatic login, a credential dialog, cancellation and timeouts against a local demonstration server.

- Applications can hide individual controls in the built-in PDF toolbar and read the current setting. Example 049 demonstrates choosing hidden items and restoring the default toolbar.

- Example 048 now offers nine chart variants through a Chart type ComboBox, preserving values when switching between them.

- Example 048 displays an offline Chart.js bar chart, updates its values from AutoIt and reports clicked bars back to the AutoIt log.

- Example 047 can download and extract a Fixed Version Runtime matching AutoIt x86/x64, then run its preview from the local Runtime folder without a system installation. Download progress and cancellation are available.

- Example 047 checks the available WebView2 Runtime version, previews a local page, and asks before opening Microsoft's Runtime download page. A simulated missing-Runtime mode allows testing the prompt without uninstalling software.

- Example 043 now adapts its panels and native text to display scaling and window snapping, and separates WebView2 from native controls to address an overlapping label artifact.

- Example 043 shows how an AutoIt host can keep its embedded WebView2 panel fitted when moving between displays with different Windows scaling. Visible mixed-monitor behavior still requires confirmation.

- Applications can start two JavaScript requests without waiting for either result and collect each JSON result later from the AutoIt event loop. Example 044 shows the request IDs and results.
- Example 044 now separates its browser host from native controls to address the gray label-like overlay covering WebView2 content.

- Example 045 hosts WebView2 separately from its native controls to prevent the gray overlay covering browser content.

- Applications can optionally deliver selected WebView2 notifications from their AutoIt event loop and inspect queue overflow. Example 045 demonstrates bounded message delivery; runtime validation remains pending.

- Example 046 hosts WebView2 separately from native controls to prevent the gray overlay covering its RPC test page.

- Applications can now choose a WebView2 profile's light or dark appearance and its tracking-prevention level, and request Fluent overlay scroll bars at startup. Example 042 demonstrates the native settings and their readback.

- Applications can now receive a native notification when a page element enters or leaves full-screen mode in WebView2 and read that state directly. Example 041 provides an interactive check.

- Example 040 now uses a separate browser window aligned beside its AutoIt controls to address the stray rectangle that covered part of the page heading.

- Applications can now set the WebView2 language and browser arguments before startup, and explicitly enable Windows-account sign-in support for eligible Microsoft identity sites. Example 040 shows the language and browser user agent without enabling sign-in.

- Applications can now change and read the native WebView2 background color beneath transparent page content. Example 039 demonstrates opaque colors and full transparency without the unwanted gray overlay in the page corner.
- Example 038 opens an EPUB book in the embedded WebView2 reader and lets users select another local EPUB from the reader toolbar.
- Applications can now disable WebView2's browser shortcuts or intercept a selected key without disabling text editing shortcuts. Example 037 shows how F5 behaves in each mode.
- Example 036 now offers a page-leaving scenario with unsaved changes, allowing users to check the AutoIt Leave/Stay response to a JavaScript `beforeunload` request.
- Example 004 now applies the JavaScript alert checkbox after reloading its page, so clearing the checkbox suppresses the native alert and checking it restores the alert. Its operation log also identifies checkbox and page-button clicks.
- Fixed WebView2 setting switches so enabling JavaScript alerts, context menus, DevTools and other Boolean settings actually reaches the native control. Example 009 can now restore its native browser alert after unlocking.
- Examples 002 and 009 now identify clicks on their WebView2 page buttons in the AutoIt operation log. Example 009 reloads the page after locking or unlocking so its JavaScript alert setting applies to the loaded document. Example 010 logs clicks and focus changes in its page input field without recording typed content.
- Step-by-step examples 002, 004–007 and 009–010 now show the results of each action in a scrolling AutoIt log beside WebView2, with a yellow guide explaining how to test the feature.
- Examples 004 and 009 now clearly show how to open a JavaScript alert and when the browser displays or suppresses it. Their initial settings explicitly enable the alert so the first click demonstrates a visible browser dialog.
- Interactive examples with operation logs now show the date, time and `AutoIt` source beside native button clicks. Example 031 identifies browser-trusted page clicks as `WebView2` actions while keeping automated smoke actions distinct.
- Example 036 now opens an AutoIt pop-up for JavaScript alerts, confirmations and prompts, so the page's message and available choices are visible while the script waits for a response.
- Applications can handle JavaScript alerts, confirmations and prompts from AutoIt, including answering them later from the event loop. Example 036 shows the returned page values and automatic dismissal of unanswered requests.

- Example 031 now identifies whether a logged button click came from AutoIt or the WebView2 page and separates each click from the preceding activity.

- Applications can postpone a page or iframe permission request, inspect its origin and kind, then allow or deny it from their event loop. Pending requests can also be cancelled or timed out; example 031 demonstrates both immediate and deferred geolocation decisions.

- Fixed iframe destruction so a callback that closes a view cannot clear a frame created afterward in a reused tracking slot.
- Interactive examples with an AutoIt operation log now separate manual button actions with a blank line and a timestamped button-caption entry, making each action and its results easier to follow.
- Fixed example 027 so its four action buttons stay together above the WebView2 content when the window opens maximized or is resized. Each click now starts a separate, labeled group in the operation log.
- Applications can now observe iframe name changes and the stages when iframe content starts loading and its HTML is parsed. Example 027 logs these events during a frame reload.
- Operation logs in interactive examples now use a light-green background. Examples 034 and 035 also fill the available log-panel height as soon as their windows open maximized.
- Applications can now track dedicated workers created by the main document or another worker, including the immediate parent worker ID. Example 035 shows the hierarchy and direct JSON replies alongside iframe-owned workers.
- Examples 200–218 and 220–221 now maximize before they are shown, so their windows do not visibly change size during startup.
- Fixed early examples so WebView2 fills the maximized window at startup, follows window resizing, and uses a separate profile for each example instead of the browser's default profile.
- Example windows now open maximized within the Windows work area, with their title bars and taskbar visible. Interactive examples with useful step-by-step checks now show a scrolling AutoIt operation log and a yellow guide beside the WebView2 content.
- Fixed example 034 so its controls no longer cover the WebView2 heading or leave an oversized gray area when the window is enlarged.
- Example 034 now keeps a scrolling operation log grouped by button clicks beside WebView2 and explains the expected rejection of messages sent after a worker ends.
- Applications can now send JSON to a dedicated worker started by an iframe, receive its JSON replies, and detect when it ends. Example 034 demonstrates the complete exchange.
- Applications can now detect when an iframe starts a dedicated worker and read its frame ID and script address. Example 034 shows this using local files.
- Added native tracking of nested iframes and a parent-frame ID lookup, so applications can list the full frame hierarchy and run scripts in a selected child frame. Updated example 028 to demonstrate both actions.

## 0.6.0 - 2026-11-08

- Added virtual HTTPS host mapping so local web applications can load their files through WebView2 without a separate server.
- Added document-audio activity and mute controls with change notifications, so applications can mute a view while playback continues.
- Added native iframe tracking, frame-specific JavaScript execution, two-way frame messages and origin-scoped COM host objects.
- Added immediate permission decisions with origin and permission-kind information. Hosts can allow, deny or keep the browser default, and can choose whether a decision is saved in the profile.
- Added a standalone Blazor WebAssembly calendar example, plus virtual-host, nested-frame, dark-appearance, XPath and geolocation-permission examples.
- Added standalone adaptations of upstream examples 000–021 as examples 200–221; incomplete capabilities are marked WIP.
- Added a local Markdown viewer and a native Markdown message-box example.
- Fixed large CDP string extraction and JSON escape decoding for Unicode and literal backslash paths.


## 0.5.0 - 2026-09-27

- Added managed tabs with create, activate, close and list operations, plus a list of all live WebView2 instances.
- Added configurable wait callbacks; callback `@error` is reported as `$WEBVIEW2_ERR_USER_ABORT` and the callback error is retained in `@extended`.
- Added diagnostic levels, console output and a common error-recording helper.
- Retried transient native window-handle and visibility errors during managed tab creation and activation.
- Normalized UDF and example functions to one `Return` point and documented command variants in function headers.
- Preserved helper `@error/@extended` through direct forwarding functions, including IE-style aliases.
- Kept existing public function signatures and previously assigned error-code numbers.

## 0.4.0 - 2026-09-21

- Added `WebView2_Advanced.au3` with raw CDP calls, initialization scripts, cookies, browser-data helpers, User-Agent override, URL-pattern ad blocking, frame metadata, screenshot capture and runtime-dependent extension helpers.
- Added screenshot output as Base64, AutoIt `Binary`, and file.
- Added PDF output as Base64, AutoIt `Binary`, and file.
- Added MHTML output as string, UTF-8 AutoIt `Binary`, and file.
- Added `WebView2_IECompat.au3` with WebView2-native helpers covering the practical migration surface of standard `IE.au3`.
- Added examples 14-20 for CDP, cookies, PDF/MHTML, frames, ad blocking, extensions and IE.au3 migration.
- Added `docs/API_COMPARISON.md` mapping NetWebView2Lib, au3WebDriver and IE.au3 to the native WebView2 UDF.
- Preserved the stable v0.1.5+ COM lifetime/shutdown model.


## 0.3.0 - 2026-09-20

- Added `WebView2_DOM.au3`, a native DOM automation layer inspired by applicable `au3WebDriver` core/helper patterns.
- Added CSS/XPath/id/name/tag/link locator strategies and opaque document-scoped element tokens.
- Added element actions, style access, event dispatch, highlighting, select/option helpers and table extraction.
- Added `LoadWait`, `WaitElement`, `WaitScript`, local/session storage, devicePixelRatio, frame count and Fullscreen API helpers.
- Added examples 11-13 for DOM automation, wait/storage and select/table workflows.
- Added explicit mapping documentation explaining which au3WebDriver concepts are applicable to embedded WebView2 and which remain intentionally out of scope.
- Corrected the internal JavaScript string-literal escaping helper so backslashes, quotes, CR/LF and TAB are escaped using AutoIt string semantics.

## 0.2.0 - 2026-09-16

- Expanded the native API with selected capabilities inspired by NetWebView2Lib.
- Added ICoreWebView2Settings support for script, web-message, status bar, DevTools, context-menu, script-dialog, host-object, zoom-control and built-in error-page settings.
- Added IsReady, browser PID, reset zoom, print, HTML source, selected text, CSS injection/clear and focus helpers.
- Added conservative LockWebView / UnlockWebView helpers.
- Added seven feature-focused examples comparable to common NetWebView2Lib demos.
- Preserved the stable COM lifetime and shutdown behavior established in 0.1.5.

All notable project changes are documented here.

## 0.1.5 - 2026-09-16

### Fixed
- Removed explicit `Release()` calls for persistent Environment, Controller, and Core AutoIt COM wrappers to prevent double-release during shutdown.
- Disposal order is now event unsubscribe -> `Controller.Close()` -> clear Core wrapper -> clear Controller wrapper.
- Global cleanup now clears the Environment wrapper before deleting callback objects and calling `CoUninitialize()`.
- Added detailed `DISPOSE` and `CLEANUP` tracing around every shutdown stage.
- Event subscription tokens are cleared immediately after successful unsubscribe.
- No public API changes.

## 0.1.5 - 2026-09-16

### Fixed
- Added a temporary `AddRef()` for borrowed WebView2 EventArgs pointers wrapped with `ObjCreateInterface()` in NavigationStarting, NavigationCompleted, and WebMessageReceived callbacks.
- Added detailed callback tracing to isolate native callback/lifetime failures and user-callback boundaries.
- No public API changes.

## 0.1.3 - 2026-09-16

### Fixed
- Replaced `_WinAPI_CoInitialize()` result handling with direct `CoInitializeEx()` HRESULT handling.
- Treats both `S_OK` and `S_FALSE` as successful COM initialization.
- Uses `FAILED(HRESULT)` semantics (negative signed HRESULT) so `RPC_E_CHANGED_MODE` and other failures remain errors.
- Balances every successful `CoInitializeEx()` call, including `S_FALSE`, with `CoUninitialize()` during `_WebView2_Cleanup()`.
- COM initialization diagnostics now include the HRESULT value in hexadecimal form.

## 0.1.1 - 2026-09-16

### Fixed
- Added an internal Win32 `MSG` structure definition used by the message pump; fixes AU3Check error for undeclared `$tagMSG`.
- Made `WebView2_Core.au3` include its own internal dependencies so it can be checked directly with AU3Check.
- Made `WebView2_CallbackObject.au3` include `WebView2_Constants.au3` directly for standalone AU3Check validation.

## [0.1.0] - 2026-09-16

### Added

- First reusable `WebView2.au3` UDF package based on the native AutoIt WebView2 approach.
- Shared WebView2 environment with multi-instance controller management.
- Runtime detection and runtime version query.
- Navigation, HTML-string navigation, history, reload and stop.
- Bounds, resize-to-parent, visibility and zoom operations.
- Source URI and document title accessors.
- Synchronous wrapper for WebView2 `ExecuteScript()` using Win32 message pumping.
- Native-to-web string/JSON messages.
- NavigationStarting, NavigationCompleted, DocumentTitleChanged and WebMessageReceived callbacks.
- DevTools command.
- x86/x64 loader discovery.
- Official NuGet loader acquisition helper pinned to Microsoft.Web.WebView2 1.0.4191.47.
- GitHub-style examples, API documentation, architecture notes and third-party attribution.
