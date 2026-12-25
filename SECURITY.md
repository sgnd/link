# Security

Link has no code yet. Coming soon: it will carry commands between a person's
devices and the command line on their own computer, so a bug in it could let
someone read what passes or make the machine act.

## Report a problem

Please don't open a public issue for a security problem. Report it privately:

1. Open the [Security tab](https://github.com/sgnd/link/security) of this repo.
2. Click **Report a vulnerability**.

Include what you found, how to reproduce it, and what an attacker could do.
You get an answer within a week. Once it is fixed, a new release says that a
security fix shipped.

## What the design requires

A report about the design is welcome now.

- The relay never sees the pairing code, a message body or a key.
- A browser makes nothing act; only a paired phone's signed request or the
  person at the machine does.
- The command line it serves keeps its own guards: Link runs it as an agent,
  and an agent can never answer a person's question.
