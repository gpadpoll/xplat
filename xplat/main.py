"""
Entrypoint for CLI.

This is the main entry point for the xplat CLI application.
It provides configuration management capabilities through the config command.
"""
import typer

from xplat.commands import config

app = typer.Typer(
    no_args_is_help=True,
    help="xplat: Minimal Experimentation Platform for AI/ML Apps",
    rich_markup_mode="rich",
)
app.add_typer(config.app, name="config", help="manage configuration settings")


def xp():
    app()


if __name__ == "__main__":
    app()
