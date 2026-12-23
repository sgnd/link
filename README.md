# link

The machine link of [cuwan](https://github.com/sgnd/cuwan) and
[kongkow](https://github.com/sgnd/kongkow): one Go module that lets a
person's web app and phone reach the command line on their own computer,
through a relay that cannot read what passes.

Each product ships it as a second program next to its command line
(`cuwan-link`, `kongkow-link`), opt in, signed and released with it. The
command line itself makes no new network call.

## How it works

| Part | How |
|---|---|
| Pairing | A short code shown on the machine, used in a password-authenticated key exchange (CPace), so the relay never sees the code. The person confirms a check number on the machine |
| Sessions | End to end from the first message: a Noise IK handshake with a hybrid post-quantum key (X-Wing), fresh keys per session, no fallback |
| Requests | An allowlist per product. Every write is a request signed by the paired phone and checked on the machine; a browser makes nothing act |
| Revoke | From the machine at any time, or by the device itself |
| Relay | Passes ciphertext and stores no message body |

Code: Coming soon.

## Security

See [SECURITY.md](SECURITY.md) to report a problem privately.

## License

link is free and open source under the
[GNU Affero General Public License v3.0](LICENSE) (AGPL-3.0). If you change
it and give it to others, or let them use it over a network, you must share
the source code of your version under the same license.

© Sugeng Agung Suganda
