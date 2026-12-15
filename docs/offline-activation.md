# Offline activation

RoboTouchstone is designed for environments where audit data cannot leave the machine. License activation therefore does not require the audit machine to be online.

## Standard offline flow

```text
1. Purchase or renew a license on any machine that can access the customer channel.
2. Download or receive the customer-specific license.json.
3. Transfer it to the audit machine using approved media or file transfer.
4. Import it locally with touchstone license import.
5. Run audits without network access.
```

## Verify before transfer

On a trusted machine, inspect the license metadata:

```bash
touchstone license show license.json
```

Do not edit the file. Changing the tier, expiry, licensee, whitespace-sensitive payload, or signature invalidates the license.

## Transfer guidance

Use a transfer method approved by the customer's security policy, for example:

- company-managed secure file transfer;
- encrypted removable media;
- an internal artifact server;
- a customer-managed secrets or configuration system.

Do not place customer-specific license files in public object storage, public GitHub repositories, shared drives without access control, or unencrypted email if your policy prohibits it.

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

This is a deployment-level network restriction in addition to the product's local-first design.

## Renewal on offline machines

When a license is renewed:

1. obtain the new `license.json` through the customer channel;
2. transfer it to the audit machine;
3. import it with the same RoboTouchstone home used by audits;
4. verify the new expiry with `license show`.

Old sessions and reports are not modified by renewal.
