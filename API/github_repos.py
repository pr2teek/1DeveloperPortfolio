import json
import urllib.request

username = "pr2teek"
url = "https://api.github.com/users/" + username + "/repos"

request = urllib.request.Request(
    url,
    headers={"User-Agent": "DeveloperPortfolio"}
)

with urllib.request.urlopen(request) as response:
    repos = json.loads(response.read().decode("utf-8"))

with open("API/github_repos.json", "w") as file:
    json.dump(repos, file, indent=4)

print("GitHub Repositories Retrieved!")
print("Total repositories:", len(repos))

for repo in repos:
    print("-", repo["name"])

print("Saved to API/github_repos.json")
