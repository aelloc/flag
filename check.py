import os
import subprocess 

result = subprocess.run(["git", "remote", "-v"], capture_output=True, text=True)

github_included = "github" in result.stdout 
oss_included = "oss" in result.stdout 
codeberg_included = "codeberg" in result.stdout

if not github_included: 
    os.system("git remote set-url --add --push origin git@github.com:aelloc/flag.git")

if not oss_included: 
    os.system("git remote set-url --add --push origin ssh://gitea@git.oss.uzinfocom.uz:2223/akmal/flag.git")

if not codeberg_included: 
    os.system("git remote set-url --add --push origin ssh://git@codeberg.org/aelloc/flag.git")
