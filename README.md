# Monolytics – Session Replay & Surveys (Google Tag Manager template)

This tag template installs the [Monolytics](https://monolytics.app) tracker
on a website through Google Tag Manager. Monolytics records sessions, builds
heatmaps and shows surveys; the tracker sends what it collects to your
Monolytics site.

## What the tag does

1. Checks that the domain code is a nonempty text value.
2. Sets `window._monolyticsSettings` to your domain code and the install
   source `gtm`, and keeps any existing `window.monolytics` command queue.
3. Follows Google consent mode for `analytics_storage` (see
   [Cookie consent](#cookie-consent)).
4. Loads `https://cloud.monolytics.app/tracker.js` once per page.

The tag reports success when the tracker script has loaded. It fails, and
loads nothing, when the domain code is empty, or when the page already runs
Monolytics for another domain code. Use one installation method per page:
this tag or the HTML snippet from Monolytics, not both with different codes.

## Install

1. In Monolytics, add your site, open it and choose **Install Tracking Code**.
   Copy the `domainCode` value from the snippet.
2. In Google Tag Manager, open your container, go to **Tags**, choose
   **New**, then **Tag Configuration**, and pick **Monolytics – Session
   Replay & Surveys** from the Community Template Gallery.
3. Paste the domain code into **Domain code**.
4. Choose the **All Pages** trigger (or the pages you want recorded), save
   the tag, then **Submit** and **Publish** the container.
5. Open your site, then click **Verify Installation** in Monolytics.

## Cookie consent

The tag follows Google consent mode on its own: it records only while
`analytics_storage` is granted, and a container without consent mode records
as usual. [How to connect your banner](https://monolytics.app/cookie-consent/)

- Consent granted, or a container without consent mode: the tracker records
  as usual.
- Consent denied when the tag fires: the tracker loads with tracking off and
  records nothing.
- Consent granted later on the same page: the tag turns tracking on.
- Consent withdrawn: the tag turns tracking off. When consent comes back, the
  tag turns tracking on again, on that page or, without the snippet below, on
  the next one.
- The Monolytics snippet is also on the page: the tag turns tracking off when
  consent is denied and otherwise leaves the snippet's setting alone.

Your banner must set the consent mode default before this tag fires, for
example with the **Consent Initialization - All Pages** trigger.

## Update

Google Tag Manager shows an update notice for this template under
**Templates** when a new version is published. Open the template, review the
changes and permissions, and accept the update, then publish the container.
Tracker improvements reach your site without a template update: the tag
always loads the current tracker.

## Permissions

| Permission                | Scope                                                                        | Why                                                          |
| ------------------------- | ---------------------------------------------------------------------------- | ------------------------------------------------------------ |
| Accesses global variables | `monolytics` (read, write, execute), `monolytics.q` (read, write)            | Keeps or creates the command queue, turns tracking on or off |
| Accesses global variables | `_monolyticsSettings` (read, write), `_monolyticsSettings.domainCode` (read) | Sets the settings once and detects a second installation     |
| Injects scripts           | `https://cloud.monolytics.app/tracker.js`                                    | Loads the tracker                                            |
| Accesses consent state    | `analytics_storage` (read)                                                   | Follows the visitor's consent                                |

## Support

Email support@monolytics.app or open an issue in this repository.

## License

Apache License 2.0; see [LICENSE](LICENSE).
