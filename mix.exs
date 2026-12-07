defmodule Edeliver.Mixfile do
  use Mix.Project

  @source_url "https://github.com/edeliver/edeliver"
  @version "1.10.1"

  def project do
    [
      app: :edeliver,
      version: @version,
      elixir: ">= 1.10.0",
      elixirc_paths: elixirc_paths(),
      deps: deps(),
      docs: docs(),
      package: package()
    ]
  end

  def application do
    [
      # extra_applications (not applications) so Mix doesn't prune the
      # code paths of ex_doc's dependencies, which breaks `mix docs`
      extra_applications: [],
      mod: {Edeliver, []},
      registered: [Edeliver.Supervisor, Edeliver],
      env: []
    ]
  end

  defp deps do
    [
      # runtime: false keeps distillery out of edeliver's runtime
      # applications, like the former `applications: []` did
      {:distillery, "~> 2.1.0", optional: true, runtime: false, warn_missing: false},
      {:meck, "~> 0.8.13", only: :test},
      {:ex_doc, "~> 0.40", only: :dev, runtime: false}
    ]
  end

  defp docs do
    [
      extras: [
        "CHANGELOG.md": [title: "Changelog"],
        "README.md": [title: "Usage"],
        "guides/configuration.md": [title: "Configuration"],
        "guides/docker.md": [title: "Docker Support"],
        "guides/auto-versioning.md": [title: "Auto-Versioning"],
        "guides/relup-patching.md": [title: "Relup-Patching"]
      ],
      main: "readme",
      assets: %{"assets" => "assets"},
      logo: "assets/logo.png",
      source_url: @source_url,
      source_ref: "v#{@version}",
      formatters: ["html"]
    ]
  end

  defp package do
    [
      description:
        "Build and Deploy Elixir Applications and perform " <>
          "Hot-Code Upgrades and Schema Migrations",
      licenses: ["MIT"],
      files: [
        "bin",
        "CHANGELOG.md",
        "docker",
        "lib",
        "libexec",
        "mix.exs",
        "src",
        "strategies",
        "README.md"
      ],
      maintainers: [],
      links: %{
        "Changelog" => "https://hexdocs.pm/edeliver/changelog.html",
        "GitHub" => @source_url
      }
    ]
  end

  defp elixirc_paths do
    [
      Path.join("lib", "distillery"),
      Path.join("lib", "edeliver"),
      Path.join("lib", "mix"),
      Path.join("lib", "edeliver.ex")
    ]
  end
end
