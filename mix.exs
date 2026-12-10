defmodule TableauPageFeedbackExtension.MixProject do
  use Mix.Project

  @project_url "https://github.com/halostatue/tableau_page_feedback_extension"
  @version "1.0.2"

  def project do
    [
      app: :tableau_page_feedback_extension,
      description:
        "A Tableau extension that generates feedback links (issues, discussions) for pages.",
      version: @version,
      source_url: @project_url,
      name: "TableauPageFeedbackExtension",
      elixir: "~> 1.18",
      build_embedded: Mix.env() == :prod,
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      package: package(),
      docs: docs(),
      test_coverage: test_coverage(),
      elixirc_paths: elixirc_paths(Mix.env()),
      dialyzer: [
        plt_add_apps: [:mix],
        plt_local_path: "priv/plts/project",
        plt_core_path: "priv/plts/core"
      ],
      hex: [
        ignore_advisories: hex_ignore_advisories()
      ]
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  def cli do
    [
      preferred_envs: [
        coveralls: :test,
        "coveralls.detail": :test,
        "coveralls.github": :test,
        "coveralls.html": :test,
        "coveralls.json": :test
      ]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp package do
    [
      maintainers: "Austin Ziegler",
      licenses: ["Apache-2.0"],
      files: ~w(lib .formatter.exs mix.exs *.md),
      links: %{
        "Source" => @project_url,
        "Issues" => @project_url <> "/issues"
      }
    ]
  end

  defp deps do
    [
      {:floki, "~> 0.36"},
      {:tableau, "~> 0.30", optional: true},
      {:mdex, "~> 0.14", optional: true},
      {:castore, "~> 1.0", optional: true},
      {:credo, "~> 1.0", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.29", only: [:dev, :test], runtime: false},
      {:excoveralls, "~> 0.18", only: [:dev, :test]},
      {:quokka, "~> 2.6", only: [:dev, :test], runtime: false},
      {:sobelow, "~> 0.14", only: [:dev, :test]},
      {:usage_rules, "~> 1.3", only: [:dev, :test]}
    ]
  end

  defp docs do
    [
      main: "readme",
      extras: [
        "README.md",
        "CONTRIBUTING.md": [filename: "CONTRIBUTING", title: "Contributing"],
        "CODE_OF_CONDUCT.md": [filename: "CODE_OF_CONDUCT", title: "Code of Conduct"],
        "CHANGELOG.md": [filename: "CHANGELOG", title: "CHANGELOG"],
        "LICENCE.md": [filename: "LICENCE", title: "Licence"],
        "licences/APACHE-2.0.txt": [filename: "APACHE-2.0", title: "Apache License, version 2.0"],
        "licences/dco.txt": [filename: "dco", title: "Developer Certificate of Origin"],
        "usage-rules.md": [filename: "usage-rules", title: "Agent Usage Rules"]
      ],
      source_ref: "v#{@version}",
      source_url: @project_url,
      canonical: "https://tableau-page-feedback-extension.hexdocs.pm/"
    ]
  end

  defp test_coverage do
    [
      tool: ExCoveralls
    ]
  end

  defp hex_ignore_advisories do
    []
  end
end
