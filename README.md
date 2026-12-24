# chaosign-oss-builds

Unsigned iOS builds of open-source apps, compiled from upstream source tags
on GitHub Actions for the 潮签 (ChaoSign) app library. No App Store binaries.

| App | Upstream | Tag | License |
| --- | --- | --- | --- |
| Pocket Casts | https://github.com/Automattic/pocket-casts-ios | 8.26.3 | MPL-2.0 |
| Readest | https://github.com/readest/readest | v0.12.26 | AGPL-3.0 |
| Joplin | https://github.com/laurent22/joplin | v3.7.27 | AGPL-3.0-or-later |
| Nextcloud | https://github.com/nextcloud/ios | 35.3.1 | GPL-3.0 (App Store exception) |

Each IPA contains `OpenSourceLicense.txt` and `SOURCE.txt` inside the app
bundle pointing to the exact upstream source. Corresponding source is the
upstream repository at the tag above; build recipes are the workflows in
`.github/workflows/`.
