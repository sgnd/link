# Link

The machine link of [Cuwan](https://github.com/sgnd/cuwan) and
[Kongkow](https://github.com/sgnd/kongkow). **Coming soon.** Link has no code
yet: this repository holds the design, the licence and the security policy,
and no release of Cuwan or Kongkow includes it.

Link will be one Go module that lets a person's web app and phone reach the
command line on their own computer, through a relay that cannot read what
passes. Each product will ship it as a second program next to its command
line (`cuwan-link`, `kongkow-link`), opt in, signed and released with it.
The command line itself will make no new network call.

## The design

| Part | How |
|---|---|
| Pairing | A short code shown on the machine, used in a password-authenticated key exchange (CPace), so the relay never sees the code. The person confirms a check number on the machine |
| Sessions | End to end from the first message: a Noise IK handshake with a hybrid post-quantum key (X-Wing), fresh keys per session, no fallback |
| Requests | An allowlist per product. Every write is a request signed by the paired phone and checked on the machine; a browser makes nothing act |
| Revoke | From the machine at any time, or by the device itself |
| Relay | Passes ciphertext and stores no message body |

## Security

See [SECURITY.md](SECURITY.md) to report a problem privately.

## License

Link is free and open source under the
[GNU Affero General Public License v3.0](LICENSE) (AGPL-3.0). If you change
it and give it to others, or let them use it over a network, you must share
the source code of your version under the same license.

© Sugeng Agung Suganda
