# OTA feeds for LineageOS 24.0 a52xq (unofficial)

The LineageOS Updater app (Settings > System > Updater) reads one of these files
through the `lineage.updater.uri` property. Newest build first.

- `a52xq.json`: read by Beta 1 and Beta 2, which are signed with the public test
  keys. Only add zips signed with the test keys here. The last one is the
  `from-beta2` zip, which moves the phone to the release keys.
- `release.json`: read by Beta 3 and newer, signed with the release keys.
  Add every new release here, pointing at the normal zip in the GitHub release.
