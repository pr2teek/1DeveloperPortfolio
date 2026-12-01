import json
import urllib.request

username = input("Enter your GitHub username: ")

url = "https://api.github.com/users/" + username

request = urllib.request.Request(
    url,
    headers={"User-Agent": "DeveloperPortfolio"}
)

with urllib.request.urlopen(request) as response:
    profile = json.loads(response.read().decode("utf-8"))

with open("API/github_profile.json", "w") as file:
    json.dump(profile, file, indent=4)

print("\nGitHub Profile Retrieved!")
print("Username:", profile.get("login"))
print("Name:", profile.get("name"))
print("Public Repositories:", profile.get("public_repos"))
print("Followers:", profile.get("followers"))
print("Profile URL:", profile.get("html_url"))
print("Saved successfully!")
