set shell := ["fish", "-c"]

export NH_FLAKE := `echo $PWD`
export NIXPKGS_ALLOW_UNFREE := "1"
profiles-path := "/nix/var/nix/profiles"
system := `echo $system`

@default:
    just --list

[group('SANITY')]
@fmt:
    nix fmt

[group('SANITY')]
@check: fmt
    nix flake check

[group('SYSTEM')]
@test *args:
    nh os test -H sagittarius -d always {{ args }}

[group('SYSTEM')]
@switch *args:
    nh os switch -H sagittarius -d always {{ args }}

[group('SYSTEM')]
@deploy *args: check
    nh os switch -H sagittarius -d always {{ args }}

    echo -e "\n---\n\n$(date '+%x %X')" >> build.log
    just get-diff >> build.log

    git add -A
    git commit -m "deployed $(just _get-latest-gen)"

[group('SYSTEM')]
@get-updates:
    echo -e "Updating inputs...\n"
    tack init --resolver
    tack update

[group('SYSTEM')]
@update: get-updates
    git add -A
    git commit -m "chore: update inputs"

[group('MAINTENANCE')]
@gc *args:
    nh clean all --keep 1 --keep-one --cross-filesystems --optimise {{ args }}

alias pf := prefetch

[group('TOOLS')]
@prefetch url:
    nix store prefetch-file --json {{ url }} | jaq -r .hash

[group('TOOLS')]
@search:
    ns

[group('TOOLS')]
@repl:
    nix repl --expr \
    "let \
        inputs = (import ./.tack); \
        flake = builtins.getFlake (toString ./.); \
        pkgs = import inputs.nixpkgs { system = \"{{ system }}\"; }; \
    in \
        {inherit inputs flake pkgs;} // builtins // inputs.nixpkgs.lib // \
        flake.nixosConfigurations.sagittarius // flake.nixosConfigurations.sagittarius.config.home-manager.users"

[group('TOOLS')]
@get-diff:
    dix diff --min-size-delta=10MB \
    $(command rg --no-line-number --only-matching --replace '$1' ">>> (\S+\-nixos\-system\-sagittarius\-\S+)" build.log | tail -1) \
    {{ profiles-path }}/system

# Helpers

@_get-latest-gen:
    nixos-rebuild list-generations --flake $NH_FLAKE --json | jaq '.[0].generation'
