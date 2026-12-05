import pytest

from main import required_environment_variable


def test_required_environment_variable_returns_value(monkeypatch: pytest.MonkeyPatch) -> None:
    monkeypatch.setenv("SAMPLE_SETTING", "configured")

    assert required_environment_variable("SAMPLE_SETTING") == "configured"


def test_required_environment_variable_fails_when_missing(monkeypatch: pytest.MonkeyPatch) -> None:
    monkeypatch.delenv("SAMPLE_SETTING", raising=False)

    with pytest.raises(SystemExit, match="SAMPLE_SETTING"):
        required_environment_variable("SAMPLE_SETTING")
