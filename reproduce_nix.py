import os
import subprocess

def test():
    # Mock GITHUB_RUN_ID
    os.environ["GITHUB_RUN_ID"] = "12345"
    
    # Create a dummy default.nix that tries to read GITHUB_RUN_ID
    with open("test.nix", "w") as f:
        f.write('''
let
  runId = builtins.getEnv "GITHUB_RUN_ID";
in
  builtins.trace "GITHUB_RUN_ID is: ${runId}" {}
''')
    
    try:
        result = subprocess.run(["nix-build", "test.nix", "--dry-run"], capture_output=True, text=True)
        print(result.stderr)
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    test()
