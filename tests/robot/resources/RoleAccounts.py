import json
import subprocess
from pathlib import Path


def _manage_shell_command(project_root, apiserver, fixture):
    """Return (args, cwd, stdin) for running the fixture through `manage.py shell`.

    Uses the local virtualenv when it exists; otherwise runs inside the
    docker compose `apiserver` container (the setup the project docs recommend).
    The fixture is passed on stdin because tests/ isn't mounted in the container.
    """
    local_python = apiserver / 'env' / 'bin' / 'python'
    if local_python.exists():
        command = f"exec(open({str(fixture)!r}, encoding='utf-8').read())"
        return [str(local_python), 'manage.py', 'shell', '--command', command], apiserver, None

    args = ['docker', 'compose', 'exec', '-T', 'apiserver', 'python', 'manage.py', 'shell']
    return args, project_root, fixture.read_text(encoding='utf-8')


def ensure_role_accounts():
    project_root = Path(__file__).resolve().parents[3]
    apiserver = project_root / 'apiserver'
    fixture = project_root / 'tests' / 'robot' / 'resources' / 'ensure_role_accounts.py'
    args, cwd, stdin = _manage_shell_command(project_root, apiserver, fixture)

    try:
        result = subprocess.run(
            args,
            cwd=cwd,
            input=stdin,
            capture_output=True,
            text=True,
            timeout=60,
        )
    except FileNotFoundError as error:
        raise AssertionError(
            'Could not prepare instructor/director UI test accounts: no apiserver/env '
            f'virtualenv and docker is not available ({error}).'
        ) from error

    if result.returncode:
        raise AssertionError(
            'Could not prepare instructor/director UI test accounts.\n'
            f'stdout:\n{result.stdout}\nstderr:\n{result.stderr}'
        )

    for line in result.stdout.splitlines():
        if line.startswith('ROLE_FIXTURE_JSON='):
            return json.loads(line.removeprefix('ROLE_FIXTURE_JSON='))

    raise AssertionError(f'Role fixture did not return its metadata:\n{result.stdout}')
