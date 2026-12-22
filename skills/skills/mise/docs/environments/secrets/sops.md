# SOPS files

Commit a [SOPS](https://getsops.io)-encrypted `.env.json`, `.env.yaml` or
`.env.toml` file and load it with [`env._.file`](../index.md#env-file). mise
decrypts it each time it loads the environment.

<a id="example"></a>

<a id="encrypt-with-sops"></a>
## Encrypt a file and load it

This walkthrough uses an age key, which mise can decrypt without the `sops` CLI.

<a id="_1-install-the-tools"></a>
### 1. Install the tools

```sh
mise use -g sops age
```

<a id="_2-create-an-age-key"></a>
### 2. Create an age key

Reuse an existing age identity, or create one:

```sh
mkdir -p ~/.config/mise
mise exec -- age-keygen -pq=false -o ~/.config/mise/age.txt
# Public key: age1...
```

`-pq=false` makes a classic X25519 key, the kind mise's built-in decryption
reads. Since age 1.4, `age-keygen` makes post-quantum keys (`age1pq1...`) by
default; to use one, decrypt with the `sops` CLI (see
[Choose a decryption method](#choose-a-decryption-method)).

Keep `age.txt` outside the repository.

<a id="_3-encrypt-a-file"></a>
### 3. Encrypt a file

Create `.env.json` with your values. This example uses a placeholder:

`.env.json`:

```json
{
  "API_TOKEN": "replace-with-your-token"
}
```

Encrypt it with the public key that `age-keygen` printed:

```sh
mise exec -- sops encrypt -i --age "age1..." .env.json
```

`-i` replaces the plaintext file with ciphertext. Commit the encrypted file. To
edit it later, point the `sops` CLI at the key; it reads `SOPS_AGE_KEY_FILE`,
not the `MISE_` variables:

```sh
SOPS_AGE_KEY_FILE="$HOME/.config/mise/age.txt" mise exec -- sops .env.json
```

<a id="_4-load-it"></a>
### 4. Load it

`mise.toml`:

```toml
[env]
_.file = { path = ".env.json", redact = true }
```

mise now decrypts the file for `mise exec`, tasks and activated shells. Check
that the value arrives without printing it:

```sh
mise exec -- sh -c 'test -n "$API_TOKEN" && echo "API_TOKEN is set"'
```

`redact = true` keeps the values out of task output, but `mise env` still prints
them. See [Redaction and CI masking](index.md#redaction).

## Choose a decryption method

mise decrypts age-encrypted SOPS files itself, so the `sops` CLI is not needed
at runtime. For AWS KMS, GCP KMS, Azure Key Vault, HashiCorp Vault or PGP,
install the `sops` CLI, sign in to the provider, and set
[`sops.rops = false`](../../configuration/settings.md#sops.rops) so mise runs
`sops decrypt` instead. mise looks for `sops` in the project's tools first, then
on `PATH`, skipping mise shim and command-wrapper directories to avoid
re-entering mise during decryption. A shim alone does not satisfy this lookup:
without an installed configured version or another `sops` executable on `PATH`,
strict mode reports `sops command not found`.

The `sops` CLI cannot read TOML. With `sops.rops = false`, use `.env.json` or
`.env.yaml`; an encrypted `.env.toml` fails with an error.

The built-in decryption reads only classic X25519 age recipients (`age1...`). A
file encrypted to a post-quantum recipient (`age1pq1...`, what `age-keygen`
makes since age 1.4) fails with an error that names it; set `sops.rops = false`
to decrypt it with the `sops` CLI.

By default, mise stops with an error when it cannot decrypt a file, for example
when no key is found, the key is wrong, or the `sops` CLI is missing. Set
[`sops.strict = false`](../../configuration/settings.md#sops.strict) to skip the
file and continue instead.

<a id="environment-variables"></a>
## Where mise finds the age key

mise uses the first of these that is set:

1. `MISE_SOPS_AGE_KEY`, or the
   [`sops.age_key`](../../configuration/settings.md#sops.age_key) setting: the key
   itself
2. `MISE_SOPS_AGE_KEY_FILE`, or the
   [`sops.age_key_file`](../../configuration/settings.md#sops.age_key_file)
   setting: a key file
3. `SOPS_AGE_KEY_FILE`: a key file
4. `SOPS_AGE_KEY`: the key itself
5. `~/.config/mise/age.txt`

The `MISE_` variables let you give mise a different key without changing the
SOPS configuration that other tools use.

These variables can also come from `[env]`, as long as they appear before the
encrypted file. The settings, including their `MISE_` variables set in your
shell, still take precedence:

`mise.toml`:

```toml
[env]
MISE_SOPS_AGE_KEY_FILE = "~/age.txt"
_.file = ".env.yaml"
```

A key file can hold several identities, one per line. mise ignores blank lines
and lines that start with `#`, and tries each identity.

## Share with a team

Encrypt to each team member's public key, for example
`sops encrypt -i --age "age1...,age1..." .env.json`, or add a `.sops.yaml` file
with creation rules so `sops` picks the recipients itself. See the
[SOPS documentation](https://getsops.io/docs/).

## Settings

Set these under `[settings]` in a config file, with [`mise settings set`](../../cli/settings/set.md), or with a setting's environment variable where it has one. See [which value wins](../../configuration/settings.md#which-value-wins) when a setting is set in more than one place.

<a id="sops.age_key"></a>
### `sops.age_key`

Private age key for decrypting SOPS files, used before any other key source.

- Type: `string`
- Default: unset
- Environment variable: `MISE_SOPS_AGE_KEY`

Prefer the `MISE_SOPS_AGE_KEY` environment variable to writing a private key
into a config file. See
[Where mise finds the age key](sops.md#environment-variables).

<a id="sops.age_key_file"></a>
### `sops.age_key_file`

Path of an age key file for decrypting SOPS files, used after `sops.age_key` and before `SOPS_AGE_KEY_FILE`.

- Type: `path`
- Default: unset
- Environment variable: `MISE_SOPS_AGE_KEY_FILE`

When neither this nor [`sops.age_key`](#sops.age_key) is set, mise tries
`SOPS_AGE_KEY_FILE`, `SOPS_AGE_KEY` and then `~/.config/mise/age.txt`. See
[Where mise finds the age key](sops.md#environment-variables).

<a id="sops.rops"></a>
### `sops.rops`

Decrypt SOPS files with mise's built-in rops library instead of the `sops` CLI.

- Type: `boolean`
- Default: `true`
- Environment variable: `MISE_SOPS_ROPS`

rops handles age keys. Set to `false` to run `sops decrypt` instead, for AWS
KMS, GCP KMS, Azure Key Vault, HashiCorp Vault or PGP keys. The CLI is slower
and cannot read TOML, so an encrypted `.env.toml` needs rops. See
[Choose a decryption method](sops.md#choose-a-decryption-method).

<a id="sops.strict"></a>
### `sops.strict`

Fail when a SOPS file cannot be decrypted, instead of skipping it.

- Type: `boolean`
- Default: `true`
- Environment variable: `MISE_SOPS_STRICT`

Decryption fails when no age key is found, the key cannot decrypt the file, or
the `sops` CLI is missing. Set to `false` to skip the file and continue.
