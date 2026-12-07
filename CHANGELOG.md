eDeliver Versions
=================

__1.10.1__

- Fixes
  - projects using distillery on Elixir 1.15 or newer failed to build releases that use the edeliver plugins `Releases.Plugin.LinkConfig` or `Releases.Plugin.ModifyRelup`, because edeliver compiled without them (regression in 1.10.0)
  - the docs build (`mix docs` and `mix hex.publish`) works on current Elixir again; CI builds the docs and the Hex package on Elixir 1.15 and 1.20
  - links point to `github.com/edeliver/edeliver` instead of the old `boldpoker` org, and the docs include the configuration guide

__1.10.0__

- Backwards incompatible changes
  - the default `DELIVER_TO` is now `~/apps`, the `apps` directory in the home of the user edeliver logs in as (was `~$APP_USER/app`). This only affects projects that don't set `DELIVER_TO` in `.deliver/config`: their next deploy goes to `~/apps` instead of the directory the current release runs from. To keep the old directory, set it in `.deliver/config`, e.g. `DELIVER_TO="~myapp/app"` where `myapp` is your `APP_USER` (defaults to the app name)
  - `edeliver ping` of releases built with `mix release` (without distillery) exits non-zero when the node is down; it exited 0 before
- Enhancements
  - handle `DOCKER_RELEASE_BASE_IMAGE` with `WORKDIR` set or set it automatically
  - edeliver compiles without distillery, so projects using mix releases on current Elixir no longer need distillery as a dependency
  - `docker/release-base.dockerfile` is based on `debian:trixie-slim`, which matches the current official elixir and erlang images (the published `edeliver/release-base:1.0` is still Ubuntu 20.04)
  - CI builds with Elixir 1.20 / OTP 29 and tests mix releases and rebar3 only
- Fixes
  - `start`, `restart` and `ping` of releases built with `mix release` (without distillery) use the `pid` command, because those releases have no `ping` command
  - `USING_DISTILLERY` can be set in `.deliver/config` to override the autodetection
  - building in a docker container failed with git 2.35.2 or newer ("detected dubious ownership")
  - reading the working dir of `DOCKER_RELEASE_BASE_IMAGE` printed a template error on current docker versions; the `ContainerConfig` fallback for old docker versions was removed

__1.9.2__

- Fixes
  - include missing default file to start release containers into hex package
  - list available releases on google container registry correctly

__1.9.1__

- Enhancements
  - add `DOCKER_HUB_ACCESS_TOKEN` to list releases on Docker Hub
  - improve listing of releases from Docker registry

- Fixes
  - creating release TAR when building in docker and with mix directly
  - listing releases on Docker Hub

__1.9.0__

- Enhancements
  - support building in docker instead on a build host
  - support building deployable docker containers containing the built release
  - support `mix release` task
  - run epmd-less in docker
  - rebar3 support

- Fixes
  - consider env when fetching deps
  - consider DEPLOY_ENVIRONMENT when globally set

__1.8.0__

- Backwards incompatible changes
  - Elixir 1.10 compatibility by @progsmile. This is minimum required version now.

__1.7.0__

- Backwards incompatible changes
  - Elixir 1.9 compatibility by @pablo-meier. This is minimum required version now.
  - Distillery 2.1.0 compatibility by @nifoc. This is minimum required version now.

__1.6.0__

- Enhancements
  - Support Distillery 2.x
- Backwards incompatible changes
  - Distillery 1.x is not supported anymore

__1.5.3__

- Fixes
  - Truly fixes broken distillery compatibility by @TokiTori

__1.5.2__

- Fixes
  - Fix broken distillery compatibility by @TokiTori

__1.5.1__

- Enhancements
  - Warnings cleanup by @kanmo
  - New autoversion option "-time" by @tejanium

__1.4.6__

_Good news everyone! Distillery compatibility is restored!_

- Enhancements
  - Require at least distillery 1.0.0
  - Remove compile warnings
  - Tests run now on all OSs
- Bug fixes
  - Fix issue with ControlPersist (#105)
  - Fix profile output dir (#254)
  - Fix posix compatibility (#147)
- Backwards incompatible changes
  - Exrm support removed . As discussed here: <https://elixirforum.com/t/edeliver-plans-to-remove-exrm-support-any-objections/12416>

__1.4.5__

- Merge pull request #248 from dmarkow/distillery-fixes
- Update docs for distillery integration
- Use correct output_dir from distillery
- Ensure docs are built for both exrm/distillery plugins
- Merge pull request #199 from otaq/master
- Sleep 1 before check node running

__1.4.4__

- Removed support for spaces in project path. It broke using multiple hosts.
- Update Readme

__1.4.3__

- Propagate exit code for the synchronous migration
- Added `post_extract_release_archive` hook
- Added support for spaces in project path.
- Pass branch variable when building release

__1.4.2__

- Support Elixir 1.3.4 in addition to 1.4

__1.4.1__

- Compatibility with elixir 1.4
- Compatibility with elixir versions 1.3.[0-3]
- Improved support for distillery as build tool

__1.4.0__

- Marked `:exrm` as `:optional` dependency. This __requires to add `:exrm`
  as dependency to the mix file of the project__ if exrm is used as build tool
- Allow to build releases using [distillery](https://github.com/bitwalker/distillery)
- Improve detection whether exrm or distillery is used as build tool

__1.3.0__

- Support distillery as release tool
- Add pre/post hook which is executed when deployed release is (re)started.
- Improve default automatic relup modifications and their api docs
- Fix compile warnings when compiling with elixir version >= `1.3.0`
- Fix problem with node command output

__1.2.10__

- Install also rebar3 on the build host
- Compatibility with elixir / mix version `1.3.0`
- Keep only valid SemVer characters in branch name from auto-versioning
- Fix ssh forwarding in non-verbose mode

__1.2.9__

- Fix detecting version of single release file
- Improve branch detection for auto-versioning
- Warn if `--auto-version` is used with `--skip-mix-clean`
- Avoid user interaction for `mix local.rebar` command

__1.2.8__

- Add `update` command to build and deploy in a single step
- Allow to append mix env as metadata to version
- Exrm `1.0.5` compatibility for node commands
- Allow to link sys.config and vm.args for each mix env

__1.2.7__

- Allow to use umbrella projects also for the `upgrade` or `build upgrade` task
- Use ssh agent forwarding on build host to allow to use private git repositories as dependencies

__1.2.6__

- Restart whole vm with most recent release for the `restart` command or `--start-deploy` option
- (Re-)start node(s) synchronously and print start progress for `--verbose` option
- Fix `upgrade` command for production deploy environments
- Improved error output

__1.2.5__

- Fix error on automatic phoenix upgrades by not suspending the ranch acceptors supervisor
- Fix passing `ECTO_REPOSITORY` env to ecto migration tasks
- Ecto 2.0 support: read ecto_repos from application env
- Fix skipping automatic relup modifications for upgrades
- Fix changing the version of an old release which is build for an upgrade
- Fix `--mix-env` option

__1.2.4__

- Support migrations for ecto version >= 2.0

__1.2.3__

- Improve displaying of revisions contained in the running release.

__1.2.2__

- Fix detecting branch name on build host for `--autoversion=branch[-unless-master]` option.

__1.2.1__

- Fix syntax on migrate task with down operation

__1.2.0__

- Add `upgrade` task to automatically upgrade all nodes
- Add auto-versioning to append metadata to release versions
- Add command help `mix edeliver help <command>`
- Add automatic relup modifications
- Experimental support for auto-upgrades of phoenix apps

__1.1.6__

- Fix issue caused by CDPATH being set

__1.1.5__

- Fix displaying all output for node commands

__1.1.4__

- Fix selecting release when deploying and no version is given

__1.1.3__

- Fix hex.pm release by adding missing mix.exs

__1.1.2__

- Fix ssh warning if edeliver is used as mix task
- Allow user interaction when building in verbose mode
- Suppress printing app script version if app script was generated with recent exrm version
- Fix skipping git clean when SKIP_GIT_CLEAN env is set
- Show very verbose output of exrm release task if it fails
- Fix name of post hook which is executed after updating the deps

__1.1.1__

- added command line option `--mix-env=<env>`
- automatic authorization of/on release store host
- allow to build different apps in one project when `APP` env is used
- use always explicit compilation for exrm compatibility

__1.1.0__

- allow incremental builds to decrease build time
- support for executing ecto migrations
- support exrm versions from `0.16.0` to > `1.0.0`
- allow to link sys.config and vm.args in release
- display command output when build command failed
- keeps build repository size constant
- return correct status code if mix command failed
- deploy release non-interactively if also upgrade exists
- install hex non-interactive

__1.0.0__

- initial version with elixir support
