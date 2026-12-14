# Upgrade Netsody via Homebrew

## Netsody Agent
`brew upgrade netsody/tap/netsody`

### Repair a 1.0.0-rc.4 LaunchDaemon after upgrading to 1.0.0-rc.5 (macOS)

If your existing service was installed with 1.0.0-rc.4, its LaunchDaemon may still pass the `--token` option that 1.0.0-rc.5 no longer accepts.
After the upgrade, the service can exit with code 2 and report `unexpected argument '--token' found`.
Reinstalling the `netsody-beta` formula alone does not replace the existing LaunchDaemon definition.

Before removing the service, inspect its current definition and note any custom options that you need to pass again when reinstalling it:

```sh
plutil -p /Library/LaunchDaemons/netsody-agent.plist
```

Recreate and start the service with the current agent, adding your own custom options to `service install` if necessary:

```sh
sudo netsody service uninstall
sudo netsody service install
sudo netsody service start
```

For example, the verified repair of a service with custom configuration, logging, and working-directory settings used the following `service install` command between the uninstall and start commands above.
Adapt or omit these options to match your old plist instead of copying them unconditionally:

```sh
sudo netsody service install \
  --service-config /etc/netsody/config.toml \
  --service-log-file /var/log/netsody.log \
  --service-log-level info \
  --working-directory /etc/netsody
```

Verify the new definition and the running service:

```sh
plutil -p /Library/LaunchDaemons/netsody-agent.plist
sudo launchctl print system/netsody-agent
netsody status
```

The plist should no longer contain `--token`, `launchctl` should report `state = running` and `last exit code = 0`, and `netsody status` should report a normal agent status.

## Netsody UI (macOS App)
`brew upgrade --no-quarantine netsody/tap/netsody-ui`
