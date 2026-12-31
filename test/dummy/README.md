# Dummy app

This Rails app is a host that proves `recording_studio_site_settings`.

It is not the product. The product is the gem README and the admin screen for name, logos, and tab icon.

## Sign in

- Email: `admin@admin.com`
- Password: `Password`

`member@admin.com` / `Password` has no admin grant and gets 403 on the site settings screen.

## Routes that matter

- `/users/sign_in`
- `/recording_studio_site_settings/settings` — the site name, logos, and favicon admin screen
- `/admin` — Admin mount with the Site section

Seeded Admin has a name, a square logo, and a wide logo. Seeded Empty Admin has a name and empty marks. Neither seed has a favicon. Dummy parents those site settings on AdminRoot, not on a Workspace. Dummy sets `site_root_types` to `AdminRoot`. Hosts still default to `Workspace`. The admin mark rows are an Avatar or wide image plus Attachable's Add or Change button, not a dropzone. Empty square, wide, and favicon slots show a photo icon. Dummy home and dummy docs print the wide logo in a sidebar from the Admin site root, even when Root Switchable is on a Workspace. Dummy pins Recording Studio at `~> 7.17` (`v7.17.0`), Accessible at `~> 0.71` (`v0.71.0`), Attachable at `~> 0.50` (`v0.50.0`), Admin at `~> 2.35` (`v2.35.0`), Users at `~> 0.59` (`v0.59.0`), Root Switchable at `~> 0.23` (`v0.23.0`), Metrics at `~> 0.12` (`v0.12.0`), Trashable at `~> 1.4` (`v1.4.0`, `require: false`), Cache at `~> 0.11` (`v0.11.0`), API at `~> 1.34` (`v1.34.0`), Moveable at `~> 6.2` (`v6.2.0`), Icons at `~> 0.6` (`v0.6.0`), Logs at `~> 0.10` (`v0.10.0`, `require: false`), Orderable at `~> 0.13` (`v0.13.0`), and Flatpack at `~> 0.5` (`v0.5.42`). Dummy does not override core `default_layout`. The dummy layout head may print `recording_studio_site_favicon` from that same Admin site root.
