# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.8.0] - 2026-12-31

### Changed
- Development Gemfiles pin Recording Studio `~> 7.17` (`v7.17.0`), Flatpack `~> 0.5` (`v0.5.42`), Accessible `~> 0.71` (`v0.71.0`), Admin `~> 2.35` (`v2.35.0`), API `~> 1.34` (`v1.34.0`), Attachable `~> 0.50` (`v0.50.0`), Icons `~> 0.6` (`v0.6.0`), Logs `~> 0.10` (`v0.10.0`), Metrics `~> 0.12` (`v0.12.0`), Moveable `~> 6.2` (`v6.2.0`), Trashable `~> 1.4` (`v1.4.0`), and Orderable `~> 0.13` (`v0.13.0`). Dummy also pins Cache `~> 0.11` (`v0.11.0`), Root Switchable `~> 0.23` (`v0.23.0`), and Users `~> 0.59` (`v0.59.0`). These are development and test dependencies. Gemspec runtime floors are unchanged.
- Dummy API config sets `root_type` and drops `api_management_authorization_required`. Dummy Admin drops `root_section`. Dummy adds `AdminHomeWidget`, Orderable on the admin root, and the Trashable, Orderable, Attachable slot, Users, Core, and API migrations those tags need.
- Dummy Puma pin loosens from `8.1.2` to `~> 8.2` so the lock can take Puma `8.2.1`.
- Security: lockfile-only dependency updates (root: bcrypt 3.1.22, crass 1.0.10, debug 1.13.3, devise 5.0.4, nokogiri 1.20.0, puma 8.2.1, rdoc 8.2.0, simplecov 1.3.3; dummy: bootsnap 1.27.1, crass 1.0.10, debug 1.13.3, jwt 3.6.0, kamal 2.13.0, msgpack 1.8.8, net-ssh 7.3.11, nokogiri 1.20.0, omniauth 2.4.3, puma 8.2.1, rdoc 8.2.0).

### Upgrade notes
- Bump to `0.8.0`. This gem ships no new migration. Public methods are unchanged.
- Hosts that copy the development pin set should use the tags above, including Flatpack `v0.5.42` and Orderable `v0.13.0` when Admin is loaded.
- Hosts on API `1.26` or newer need `config.root_type` and must not set `api_management_authorization_required`.
- Hosts on Admin `2.33` or newer need Orderable, Trashable `trash_root` / `purge_at`, and an `AdminHomeWidget` recordable. Drop `root_section` from `recording_studio_admin_for`.
- Hosts on Attachable `0.46` need the `slot` column on attachments.

## [0.7.1] - 2026-12-08

### Changed
- Logo and favicon lookup calls Attachable `images(per_page: 24, include_files: false)`, so it does not load file attachments or blobs. The list is remembered on the site root object. Later reads on that object reuse it while the attachment rows still point at the same recordables. Saving clears it. A direct-upload replace or a cleared mark loads the list again.
- Replacing a mark prepares the new bytes with Attachable `DirectUpload.prepare_from_io!` and signs that blob for `attachable_upload`. Attachable 0.42 rejects a plain `ActiveStorage::Blob` signed id.
- Require `recording_studio_attachable` `>= 0.42.2`, `< 1.0`. Development Gemfiles pin Attachable `~> 0.42` (`v0.42.3`). Flatpack stays `~> 0.2` and moves to `v0.2.22`, because Attachable 0.42.3 requires `flat_pack >= 0.2.22`.
- Dummy app pins RS Users v0.41.0 and no longer pre-registers `users_update`.
- Dummy app copies Attachable migration `20261125040000` (`rights_confirmed_at` and `rights_confirmed_by` on attachments).
- Dummy app pins Puma `8.1.2` and `image_processing` `~> 2.0` (`2.3.1`). The lock also moves `net-ssh` to `7.3.10`, `rack-protection` to `4.2.2`, and `brakeman` to `8.1.1`. Bundler Audit and Brakeman flagged the previous versions.
- `.ruby-version` is `3.3.14`. Brakeman 8.1.1 flags `3.3.13` for CVE-2026-132825.

### Upgrade notes
- Bump to `0.7.1`. This gem ships no new migration. Public methods are unchanged. Marks on the screen look the same.
- Require Attachable `>= 0.42.2` (GitHub tag `v0.42.3`). Run Attachable's pending migrations, including `20261125040000_add_rights_confirmation_to_recording_studio_attachable_attachments`, if you have not.
- Hosts need `flat_pack >= 0.2.22`. Attachable 0.42.3 will not resolve on an older Flatpack.
- A forged upload signed id is refused with `signed_blob_id is invalid or expired. Prepare an upload first and use the signed_blob_id it returns.` Attachable 0.42 replaced the older `mismatched purpose` alert.

## [0.7.0] - 2026-11-19

### Changed
- Development Gemfiles pin Recording Studio `~> 7.8` (`v7.8.0`), Flatpack `~> 0.2` (`v0.2.0`), Accessible `~> 0.58` (`v0.58.0`), Admin `~> 2.20` (`v2.20.0`), API `~> 1.21` (`v1.21.2`), Attachable `~> 0.34` (`v0.34.0`), Icons `~> 0.5` (`v0.5.0`), Logs `~> 0.9` (`v0.9.0`), Metrics `~> 0.10` (`v0.10.0`), Moveable `~> 6.1` (`v6.1.0`), and Trashable `~> 1.3` (`v1.3.0`). Dummy also pins Cache `~> 0.8` (`v0.8.0`) and Root Switchable `~> 0.17` (`v0.17.0`). Users stays `v0.32.0`. Dummy Puma stays `8.1.1`. Gemspec bounds are unchanged.
- The dummy app drops the manual `flat_pack/heroicons` importmap pin. Flatpack 0.2 renders icons on the server.
- The dummy app adds `config/recording_studio_api.yml`. API `1.21.2` raises at boot when that file is missing.
- The dummy app copies API migration `20261117000024_add_owner_to_recording_studio_api_api_clients` so API clients can store `owner_id`.
- The dummy app supplies `required_role: :edit` on the Users `users_update` endpoint. Users stays pinned at `v0.32.0`, which registers that endpoint with `scope_id: false` and no role. API `1.21.2` rejects that at boot. Users `v0.33.0` passes the role. This gem does not bump Users.
- Dummy `User` records skip Devise confirmation on create. Users `v0.32.0` adds confirmable and refuses password sign-in until `confirmed_at` is set. Seeded and test accounts stay able to sign in with their passwords.

### Upgrade notes
- Bump to `0.7.0`. This gem ships no new migration. Public methods are unchanged.
- Hosts MUST run the Recording Studio 7.4, 7.5 and 7.7 migrations if they have not.
- flat_pack 0.2.0 is supported; hosts moving to 0.2 must remove the manual `flat_pack/heroicons` importmap pin and any `flat-pack--icon` controller registration.
- Hosts on API `1.21.2` need `config/recording_studio_api.yml` and API migration `20261117000024` (`owner_type` and `owner_id` on API clients).
- Hosts that still pin Users `v0.32.0` must pass `required_role: :edit` on `users_update`. Users `v0.33.0` does that. This gem leaves Users at `v0.32.0`.

## [0.6.0] - 2026-11-15

### Changed
- Require `recording_studio` `>= 7.0`, `< 8.0`. Accessible is `>= 0.44.0`, `< 1.0`. Admin is `>= 2.16.0`, `< 3.0`. Attachable is `>= 0.28.0`, `< 1.0`.
- Development Gemfiles pin Recording Studio `v7.0.0`, Flatpack `v0.1.376`, Accessible `v0.44.0`, Admin `v2.16.0`, API `v0.24.0`, Attachable `v0.28.0`, Logs `v0.8.0`, Metrics `v0.9.0`, Moveable `v5.0.0`, and Trashable `v0.17.0`. Dummy also pins Users `v0.30.0` and Root Switchable `v0.16.0`. Icons stay `v0.2.1`. Cache stays `v0.6.3`. Flatpack moves to `v0.1.376` because Attachable `v0.28.0` requires `flat_pack >= 0.1.376`.
- Dummy seeds and tests that created a root with `RecordingStudio.root_recording_for` now call `RecordingStudio.create_root_recording!(recordable, actor:)`. Lookups stay on `root_recording_for`.
- The dummy app sets `config.authorize_write` to allow a write.
- The dummy app copies core migration `20261114090000_add_root_recording_id_to_recording_studio_events`, which stores `root_recording_id` on events.
- Dummy seed lookup of an existing child uses `Recording.kept`.
- Dummy pins `puma` `8.1.0` and `msgpack` `>= 1.8.7` after Bundler Audit flagged `puma` `8.0.2` and `msgpack` `1.8.3`.
- The dummy sets `RecordingStudioUser` `minimum_password_length` to `8` so the seeded `Password` accounts still sign in. Users `v0.30.0` defaults that minimum to `12`.

### Upgrade notes
- Bump to `0.6.0`. This gem ships no new migration. Public methods are unchanged.
- Require Recording Studio `>= 7.0`, `< 8.0` (GitHub tag `v7.0.0`). This gem no longer supports Recording Studio 6.
- Pin Accessible `>= 0.44.0` (tag `v0.44.0`), Admin `>= 2.16.0` (tag `v2.16.0`), and Attachable `>= 0.28.0` (tag `v0.28.0`).
- `RecordingStudio.root_recording_for` only finds a root. Create one with `RecordingStudio.create_root_recording!(recordable, actor:)`.
- Set `config.authorize_write` and pass an actor on writes.
- Name the admin root with `RecordingStudioAccessible.configuration.admin_root_resolver`. Admin `2.16.0` no longer has `site_admin_recording_resolver`. Point the mounted admin `access_recording_resolver` at `RecordingStudioAccessible.admin_root`.
- Copy core migration `20261114090000_add_root_recording_id_to_recording_studio_events` into the host before writing events.
- Hosts that copy the development pin set should use the tags above, including Flatpack `v0.1.376`.

## [0.5.7] - 2026-11-14

### Fixed
- Mark Add and Change upload through Attachable's recording direct upload on the site-settings recording (`POST recordings/:id/attachments/direct_uploads`). That endpoint authorizes `:upload` and runs `DirectUpload.prepare!` (type, size, pending uploads, storage) before it returns a signed id. A new mark posts that id to the import. Changing a mark patches the attachment. Both accept only a signed id issued for that site-settings recording. The screen no longer posts to `POST /rails/active_storage/direct_uploads`.

### Changed
- Development Gemfiles pin the current GitHub release tags (Recording Studio `v6.7.0`, Flatpack `v0.1.357`, Accessible `v0.32.0`, Admin `v2.13.0`, API `v0.23.0`, Attachable `v0.23.0`, Icons `v0.2.1`, Logs `v0.7.4`, Metrics `v0.8.0`, Moveable `v4.1.1`, Trashable `v0.14.0`; dummy also Users `v0.28.1`, Root Switchable `v0.15.0`, Cache `v0.6.3`). Gemspec bounds are unchanged. This is already-merged #34.
- Dummy lockfile bumps `omniauth` to `2.4.1` (CVE-2026-63183). The gem does not depend on OmniAuth.

### Upgrade notes
- Bump to `0.5.7`. No migration. Public methods are unchanged.
- Hosts can set `config.active_storage.draw_routes = false`. Mark uploads do not need `POST /rails/active_storage/direct_uploads`.
- A Disk service still needs its disk routes so the browser can PUT the bytes. Operations `preview_url` is still an Active Storage representation redirect (Attachable's preview route needs a session), so that redirect has to stay drawn if API clients open mark previews.

## [0.5.6] - 2026-11-11

### Fixed
- `site_settings_update` raises `RecordingStudioApi::InvalidActionInputError` for a blank or whitespace name, with a `name` detail. HTTP still returns 422. MCP gets a tool error instead of `-32603`. Nothing is saved.

### Upgrade notes
- Bump to `0.5.6`. No migration. A blank name on `site_settings_update` is now `invalid_input` (was `validation_failed`).

## [0.5.5] - 2026-11-05

### Changed
- Lock Rails to `8.1.4.1` in root and dummy Gemfile.lock (rack `3.2.8`, nokogiri `1.19.7`, loofah `2.25.3`, rails-html-sanitizer `1.7.2`; dummy `net-ssh` stays `7.3.8`).

### Upgrade notes
- Bump to `0.5.5`. No migration. Hosts should lock Rails `8.1.4.1`.

## [0.5.4] - 2026-11-02

### Changed
- Dummy and development pins move Admin to `v2.7.0` and Logs to `v0.7.2` so Admin can resolve against Recording Studio `>= 6.1.0`. The gemspec still requires Admin `~> 2.0` and does not depend on Logs.
- Bump development `rack` to `3.2.8` in root and dummy lockfiles (GHSA-2j8w-xcrc-x985, GHSA-5v64-555j-wjxm, GHSA-p8x9-v4hv-2w4g, GHSA-wvg4-6p58-3gh3).
- Bump development `nokogiri` to `1.19.7` and `rails-html-sanitizer` to `1.7.2` in both lockfiles.

### Upgrade notes
- Bump to `0.5.4`. No migration. Hosts that pin Admin `v2.7.0` also need Logs `v0.7.2` (GitHub tag) because that Admin tag depends on Logs and Logs is not on RubyGems.

## [0.5.3] - 2026-10-28

### Changed
- Stop tracking SimpleCov output (`coverage/` and `test/dummy/coverage/`) and the dummy `install_page.html` dump. Gitignore them.
- Agent docs use `RecordingStudioSiteSettings` instead of leftover template module names. Drop the unused nested dummy workflow `test/dummy/.github/workflows/ci.yml`. Real `.github/workflows` is unchanged.
- Gem suite API tests no longer mint a fake API constant. Registration, input errors, and write denial stay on dummy against the real API gem. Controller auth tests assert `Current.actor` through the Site screen instead of rewriting controller methods.
- When `current_actor_method` is unset, the Site screen uses `Current.actor` for the request (and 403s when that actor is missing).

### Removed
- Stale `UPDATE_SUMMARY.md` and `MIGRATION_NOTES.md` (they still said Recording Studio `~> 4.2` and Accessible `v0.11.1`). Install and pins live in the README (`recording_studio` `>= 6.1.0`).

### Upgrade notes
- Bump to `0.5.3`. No migration. No host changes.

## [0.5.2] - 2026-10-27

### Changed
- Require `recording_studio` `>= 6.1.0`. The test stack pins Recording Studio `v6.1.0`, Flatpack `v0.1.320`, Accessible `v0.22.1`, Admin `v2.5.1` (newest Admin tag that does not depend on Logs), Attachable `v0.22.0`, Metrics `v0.7.0`, and Trashable `v0.12.0`. Dummy also pins Users `v0.26.0`, Root Switchable `v0.11.0`, Cache `v0.6.0`, and API `v0.17.0`.
- `.ruby-version` is `3.3.13` so lint and security jobs can install Ruby on GitHub `ubuntu-latest` (26.04).
- Dummy lockfile `crass` is `1.0.8` and `net-ssh` is `7.3.8` (existing transitives; no new Gemfile gems). `view_component` is unchanged.
- Engine and dummy controllers call `recording_studio_layout`. The Site screen and dummy pages set `content_for :title` / `:subtitle`, use `flat_pack_page_nav` for back, and `register_page_nav` for dummy sign-out.

### Upgrade notes
- Pin Recording Studio `>= 6.1.0` (GitHub tag `v6.1.0`). This gem no longer supports Recording Studio 4.2.
- Replace `include RecordingStudio::UsesDefaultLayout` and `layout "recording_studio/default_layout"` with `recording_studio_layout`.
- Replace `recording_studio_page_nav` with `content_for :title` (and `:subtitle`) plus `flat_pack_page_nav`. The layout prints the heading.

## [0.5.1] - 2026-10-16

### Changed
- Tag-only Trashable bump. The `v0.5.1` tag points at #28 (`recording_studio_trashable` `v0.11.0` and Recording Studio `v4.7.0`). That commit's `VERSION` still read `0.5.0`. Do not retag.

## [0.5.0] - 2026-10-14

### Changed
- `ApplicationController` uses `RecordingStudioAccessible::ControllerAuth` for authenticate / actor / `Current.actor` wiring instead of a local copy. Public names stay the same: `authenticate_recording_studio_site_settings!`, `current_actor`, and `set_current_actor`, still driven by `RecordingStudioAdmin.configuration` (`authentication_method` / `current_actor_method`). Actor resolution matches main via `actor_resolver` (configured method when present, else `Current.actor`).
- `include ControllerAuth` / `recording_studio_auth` sit after `protect_from_forgery`, so `:verify_authenticity_token` still runs before the auth and set-actor filters (same order as main).
- `current_site_settings_root` is not exposed as a view helper (main did not have it).
- Requires Accessible `~> 0.18`. Root, dummy, and README GitHub tags track Accessible `v0.18.0`.

### Upgrade notes
- Pin Accessible `~> 0.18` (GitHub tag `v0.18.0`). No migration.
- Host overrides of `authenticate_recording_studio_site_settings!`, `current_actor`, or `set_current_actor` keep working.
- Site admin authorization (`authorize_site_settings_admin!`, BlastRadius, `require_site_root!`) is unchanged.

## [0.4.3] - 2026-10-14

### Fixed
- `preview_url` values from `site_settings_show` / `site_settings_update` came back as relative paths (`/rails/active_storage/...`) when the MCP tool call was streamed over SSE (ChatGPT sends a `progressToken` with `Accept: text/event-stream`). The streamed tool runs while the server iterates the response body, after `RecordingStudioSiteSettings::RequestBaseUrl#call` had returned and cleared the request base URL. The middleware now wraps the response body and re-establishes the base URL during `#each` (and `#call` for callable streaming bodies), forwarding `#close`. Plain JSON responses were unaffected.

## [0.4.2] - 2026-10-14

### Fixed
- `site_settings_show` / `site_settings_update` return a `preview_url` per mark that API clients such as ChatGPT can open. It was an app-relative path to the Attachable preview route (`/recording_studio_attachable/attachments/<id>/preview/<variant>`), which needs a signed-in session. It is now an absolute Active Storage redirect URL (`/rails/active_storage/representations/redirect/<signed blob id>/<variation key>/<filename>`) with a blob id that is signed, tamper-proof, and expires after `config.preview_url_expires_in` (default 10 minutes); no session needed. The host comes from `config.public_url_options`, else `Rails.application.routes.default_url_options` with a host, else the current request's base URL (captured by the new `RecordingStudioSiteSettings::RequestBaseUrl` middleware). The Attachable preview route is not opened up, and `Logo#preview_url` and the Site screen keep using it.
- Logo download failures now say which check failed. The 422 `message` is `Logo could not be used: <field> <reason>` (it was only `Logo could not be used`), a refused address names the address (`host resolves to a non-public address (198.18.0.1)`), and network failures say whether the host timed out, TLS/certificate verification failed, the connection failed, or the response was invalid.

### Added
- `config.remote_image_allowed_networks` (or `RECORDING_STUDIO_SITE_SETTINGS_REMOTE_IMAGE_ALLOWED_NETWORKS`, comma-separated CIDRs): opt-in ranges a logo download may reach even though they are private or reserved, for sandboxes whose egress proxy answers every DNS lookup with its own address (e.g. fake-IP `198.18.0.0/15`). Loopback, link-local/metadata, and unspecified addresses stay refused. Empty by default, so production behavior is unchanged.

## [0.4.1] - 2026-10-14

### Changed
- Dependency bump only: `recording_studio_accessible` to `v0.18.0` (#25). The `v0.4.1` tag points at that commit, whose `VERSION` still read `0.4.0`; the preview URL, logo error and allowed-network changes listed under 0.4.2 are not in `v0.4.1`.

## [0.4.0] - 2026-10-14

### Added
- `site_settings_update` takes one optional top-level field per mark: `square_logo_file`, `wide_logo_file`, `favicon_file` (`<slot>_file` for each `Admin::MARK_VARIANTS` slot). A value is a file object `{ download_url, file_id }` (ChatGPT's shape), an https URL string, or `null` to remove the mark. `name` is now optional; send `name`, mark fields, or both.
- The update endpoint's openapi declares the mark fields under `x-mcp-file-params` (nullable). RecordingStudio MCP 0.14+ turns them into ChatGPT file params (`_meta["openai/fileParams"]`). No MCP dependency.
- `RecordingStudioSiteSettings::Api::RemoteImage` downloads marks: https on 443, up to 3 redirects with every hop re-resolved, private/loopback/link-local/metadata addresses refused and the connection pinned, short timeouts, the Site screen's Attachable `max_file_size`, and PNG/JPEG/WebP sniffed from the bytes. SVG is refused.
- `Store.update!` takes `clear:` (slot names) and removes those marks through Attachable `RemoveAttachment`.
- `site_settings_show` marks include `variant`.

### Changed
- The update input contract types only `name` and no longer rejects unknown keys itself; the handler rejects unknown fields with 422 `invalid_input`, as before.
- Mark problems, and an update with neither `name` nor a mark field, return 422 `invalid_input` with per-field `details`. Nothing is saved when any mark fails.
- Update checks `Store.authorize_write!` before downloading anything.

### Upgrade notes
- Clients that relied on `name` being required now get 422 `invalid_input` from the handler instead.
- For ChatGPT uploads, run RecordingStudio MCP 0.14.0 or newer.

## [0.3.0] - 2026-10-14

### Added
- Operations (Admin) API endpoints `site_settings_show` (`GET site_settings`) and `site_settings_update` (`PATCH site_settings`), registered from `config.to_prepare` when `recording_studio_api` is loaded and `:operations` is configured. They appear as Admin MCP tools. Update advertises `name` in its input contract.
- `RecordingStudioSiteSettings::Api` (`registration`, `access`, `show`, `update`, `serialize`). Access matches the Site admin screen: role on the access recording, which must be the `site_admin_recording`; site root from `site_root_resolver` with a nil controller; update keeps `Store.authorize_write!`.
- `RecordingStudioSiteSettings::Admin::MARK_VARIANTS`, the preview variant per image slot. The settings screen and the API both use it.

### Changed
- Root and dummy pin `recording_studio_metrics` `v0.2.3` (needed by `recording_studio_api`). Dummy bundles `recording_studio_api` `v0.7.0` with its migrations; `AdminRoot` is an API access point and `RecordingStudioApi::ApiClient` is an access actor type in dummy.

### Upgrade notes
- No runtime dependency added. Hosts without `recording_studio_api` see no change.
- Hosts with a custom `site_root_resolver` that only reads the controller should also return a site root when `context.controller` is nil, or the API answers 404.

## [0.2.0] - 2026-10-13

### Changed
- Dummy and README GitHub tags now track Accessible `v0.11.1`, Admin `v2.0.4`, Attachable `v0.7.1`, and Root Switchable `v0.5.3`. Core stays on `v4.2.2`.
- Gemspec floors: Accessible `~> 0.11`. Attachable stays `~> 0.5` (already accepts `0.7`). Admin stays `~> 2.0`.
- Dummy Accessible schema includes 0.8–0.11 migrations: `depends_on_recording_id`, access invitations, and string roles.

### Upgrade notes
- Pin Accessible `~> 0.11`. Root and README GitHub tags track Attachable `v0.7.1`; dummy keeps Attachable `v0.5.0` because `recording_studio_user` `v0.6.2` still requires `recording_studio_attachable ~> 0.5.0`.
- Hosts already on Accessible 0.8+ should run `bin/rails generate recording_studio_accessible:migrations` then `bin/rails db:migrate` so roles are strings and invitations exist.
- Grant access through `bootstrap_owner_access!` / `grant_access`. Do not write `RecordingStudio::Access` rows directly.

### Added
- English Rails I18n keys for the Site Settings save notice and invalid-name alert under `recording_studio.site_settings.flashes.*` (`config/locales/en.yml`), resolved through `RecordingStudioSiteSettings::Copy.t` with no English `default:` fallback.
- English Rails I18n keys for public logo helper alt fallbacks under `recording_studio.site_settings.helpers.*` (`square_logo_alt` / `wide_logo_alt`), resolved through `Copy.t` with no English `default:` fallback.
- Host English override coverage: test-only fixture `test/dummy/test/locales/site_settings_host_override.en.yml` loaded into a fresh `I18n::Backend::Simple` via `load_translations` (no `I18n.load_path` mutation) plus real-page asserts after save redirect and invalid-name re-render (flashes and helper alts).
- Always-loaded boot-order guard `test/dummy/config/locales/recording_studio_site_settings_boot_override.en.yml` for the real, rarely shown public helper alt keys, asserted on the real blank-name settings screen via `recording_studio_site_wide_logo` (visible flashes stay main English when the site is named; no probe keys, probe routes, or probe controllers).
- Locale regression: French flash notice via stored translations; English render stays byte-identical to main.

### Upgrade notes
- English hosts need no change. Copy `recording_studio.site_settings.flashes.saved`, `flashes.check_name`, `helpers.square_logo_alt`, and `helpers.wide_logo_alt` into host locale files when translating.
- Admin DSL title, subtitle, link, and action texts stay main's literal English Strings.

## [0.1.0] - 2026-09-02

### Added
- Site name, square logo, wide logo, and optional favicon as this gem's source of truth. One set per site root.
- Public read API: `name_for`, `square_logo_for`, `wide_logo_for`, `logo_for`, `favicon_for`, `recording_studio_site_square_logo`, `recording_studio_site_wide_logo`, `recording_studio_site_logo`, and `recording_studio_site_favicon`.
- Public write API: `update!`, gated with Accessible `:edit` on the site root. `square_logo_io` and `wide_logo_io` attach the marks. `logo_io` writes the square slot. `favicon_io` attaches the tab icon.
- Logo and favicon storage through three Attachable image children on this gem's site-settings recording, not on the root, named `square_logo`, `wide_logo`, and `favicon`.
- One Admin section and one screen for staff to edit name, both logos, and the tab icon.
- Dummy host that seeds a named Admin site with both logos, a named empty-mark Empty Admin root, Studio and Client Studio workspaces without site settings, and a 403 actor. Dummy sets `site_root_types` to `AdminRoot`. The gem default for hosts stays `Workspace`. Dummy layout head prints the favicon link tag from the Admin site root. Dummy home and dummy docs print the wide logo in a Flatpack Sidebar from that same Admin site root. Dummy does not override core `default_layout`.

### Changed
- Admin PageNav is the back control only. The visible title is PageTitle once.
- Admin form spacing comes from Flatpack Grid. Fields stack in this order: site name, wide logo, square logo, favicon. Save and Cancel are separate Buttons after the fields.
- Mark rows stack full width. Square logo uses Attachable's file button and a square Avatar. Wide logo uses the same button and the image in real proportion. Empty Avatars pass Flatpack `icon: "photo"`. Name save is a separate form. The page does not use Flatpack FileInput.
- `SiteSetting` allowed parents follow live `site_root_types`. Dummy parents site settings on `AdminRoot` so Accessible `:edit` on that root covers writes. Hosts still default to `Workspace`.
- Dummy and the README GitHub tag track Accessible `v0.9.0`. The gemspec floor stays `~> 0.8`.
- Dummy Tailwind writes resolved gem `@source` paths before each build so core PageNav back keeps its Flatpack icon size.
- Flatpack floor is `>= 0.1.144` so empty Avatars can pass `icon: "photo"`.

### Upgrade notes
- Add `recording_studio_site_settings` `~> 0.1`.
- Pin `recording_studio ~> 4.2`, Accessible `~> 0.8`, Admin `~> 2.0`, Attachable `~> 0.5`, and Flatpack `>= 0.1.144`.
- Register `RecordingStudioSiteSettings::SiteSetting` and `RecordingStudioAttachable::Attachment`.
- Do not add name, logo, or favicon columns to core or to the root recordable.
- Read name, logos, and favicon from this gem. Do not read Attachable to print a site mark.
- Print the square mark with `recording_studio_site_square_logo` or `recording_studio_site_logo`. Print the wide mark with `recording_studio_site_wide_logo`. Print the tab icon with `recording_studio_site_favicon`. Do not depend on Attachable from other gems just for those marks.
- Set `site_root_types` in the initializer. Do not add a YAML settings file.

[Unreleased]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.8.0...HEAD
[0.8.0]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.7.1...v0.8.0
[0.7.1]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.7.0...v0.7.1
[0.7.0]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.6.0...v0.7.0
[0.6.0]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.5.7...v0.6.0
[0.5.7]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.5.6...v0.5.7
[0.5.6]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.5.5...v0.5.6
[0.5.5]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.5.4...v0.5.5
[0.5.4]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.5.3...v0.5.4
[0.5.3]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.5.2...v0.5.3
[0.5.2]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.5.1...v0.5.2
[0.5.1]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.5.0...v0.5.1
[0.5.0]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.4.3...v0.5.0
[0.4.3]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.4.2...v0.4.3
[0.4.2]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.4.1...v0.4.2
[0.4.1]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/bowerbird-app/RecordingStudio_site_settings/compare/v0.1.11...v0.2.0
[0.1.0]: https://github.com/bowerbird-app/RecordingStudio_site_settings/releases/tag/v0.1.0
