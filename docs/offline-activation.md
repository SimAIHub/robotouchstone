# Offline activation

RoboTouchstone is designed for environments where audit data cannot leave the machine. Activation therefore does not require the audit machine to be online.

## Standard offline flow

```text
1. Purchase or renew on any machine that can access the customer channel.
2. Receive the customer-specific activation package (one zip file).
3. Transfer it to the audit machine using approved media or file transfer.
4. Import it locally with touchstone activate.
5. Run audits without network access — forever, until license expiry.
```

Only step 1–2 involve any network, and they happen on a machine of your choice — never the audit machine.

## Verify before transfer

On a trusted machine, check the package integrity against the delivery channel's checksums. Do not unzip and repack it yourself: the package is validated as a whole at import time, and a modified package installs nothing.

## Transfer guidance

Use a transfer method approved by your security policy, for example:

- company-managed secure file transfer;
- encrypted removable media;
- an internal artifact server;
- a customer-managed secrets or configuration system.

Do not place customer-specific activation packages in public object storage, public GitHub repositories, shared drives without access control, or unencrypted email if your policy prohibits it.

## Fully offline Docker use

For CLI audits, explicitly disable container networking:

```bash
docker run --rm --network none \
  -v robotouchstone-home:/home/touchstone/.robotouchstone \
  -v /path/to/datasets:/data:ro \
  -v "$PWD/rt-output:/out" \
  ghcr.io/simaihub/robotouchstone:<version> \
  run /data/<dataset> --mode M1 --out /out/session
```

This is a deployment-level network restriction in addition to the product's local-first design. Even without `--network none`, the audit engine contains no network code paths — the browser UI binds to loopback only, and the account/trial endpoints are only ever contacted by explicit account commands.

## Renewal on offline machines

When a license is renewed:

1. obtain the new activation package through the customer channel;
2. transfer it to the audit machine;
3. import it into the same RoboTouchstone home (or Docker volume) used by audits;
4. verify the new expiry with `touchstone selfcheck`.

Old sessions and reports are not modified by renewal.
