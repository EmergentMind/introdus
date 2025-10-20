<div align="center">
<h1>
<img width="100" src="docs/nixos-ascendancy.png" /> <br>
</h1>
</div>

# Introdus

A library of opinionated nix modules used that provide a consistent basis for maintaining personalized nix-configs.

> Where am I now?
>
> > You're further down the rabbit hole.
> 

Thanks to past you, it seems this is another cairne in the fog, further along than the last one.

```bash
$ whoami
error: you are a strange loop
```

Steady...

The way out, is through.

## Table of Contents

    - [Why?](#why)
    - [High-level Feature Roadmap](#high-level-feature-roadmap)
    - [Design Constraints](#design-constraints)
        - [Opinionated Defaults](#opinionated-defaults)
        - [Module-First Approach](#module-first-approach)
        - [Consistent Patterns](#consistent-patterns)
        - [Documentation Guidelines](#documentation-guidelines)
        - [Testing and Assertion Guidelines](#testing-and-assertion-guidelines)
        - [Systems](#systems)
    - [Third party tooling integration](#third-party-tooling-integration)

## Why?

[emergentmind/nix-config](https://github.com/emergentmind/nix-config) has evolved substantiallly since inception. When we started there were a couple of third-party options available, such as SnowFall lib, that could have accelerated progress. However, at the time the newness of nix to us was such that we preferred to start with a strucural template and fill in gaps based on our needs and and discoveries so that we would be force to better understand the system. Learning as we went resulted in configs that were too oriented towards individual needs through duplication of code per network. Differences in personal requirements has naturally lead to divergent code. The primary downside to this is that sharing code across nix-configs becomes more tedious as divergence increases. Not only does this make adopting new features or settings a challenge, it significantly reduces the ability for outside contribution.

The issue was a known risk that we considered acceptable while we got the first iterations complete, learned the tools, and got a better sense of what our needs and gaps would be. We have reached the point where aligning to a more refined approach makes sense.

Introdus will aim to solve this problem by providing a library of tools and  nix configuration modules with opintionated defaults that suite the needs of the primary contributors but also allow for relatively convenient customization where appropriate, while allowing users to contribute to the repository without the overhead of highly personalized settings found in network specific repositories such as emergentmind/nix-config 

## High-level Feature Roadmap
Unprioritized

- [ ] Opinionated modules ingestible to personal nix-config's
- [ ] Installation and deployment tooling
- [ ] Private secrets management
- [ ] Abstracted role-based, multi-user administration

## Design Constraints

### Opinionated Defaults

Introdus will continue to provide opinionated structures and methodologies roughly in-line with the existing structure. Where possible, users should be able to cleanly override opinionated defaults to suite the needs of their systems.

### Module-First Approach

Where ever possible configuration should be established as independent, modular sets of options that can be enabled and customized per-user, per-network, or per-machine.

### Consistent Patterns

When selecting third party tools to integrate, consideration should involve minimizing adoption of opinionated patterns that are not consisted with established introdus and nix-config patterns, unless there is sufficient reason to adopt the new pattern.

### Documentation Guidelines

- More is better. Strive for in code documentation supplemented by referenced articles
- Todos, fixmes, notes, etc. should follow the pattern `# TODO(foo): bar` for consistent grepping
- Fixmes that require discussion should be moved to issues for tracking

### Testing and Assertion Guidelines

- # TODO(init): define

### Systems

Darwin support will not be a consideration for the foreseeable future

## Contributing

- # TODO(init): add guidance

## Third party tooling integration

Current considerations:
- flake-parts
- clan.lol
- https://github.com/timewave-computer/sopsidy

