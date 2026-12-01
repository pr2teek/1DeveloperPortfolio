import json
import urllib.request

url = "https://jsonplaceholder.typicode.com/posts"

print("Connecting to API...")

with urllib.request.urlopen(url) as response:
    posts = json.loads(response.read().decode("utf-8"))

with open("API/posts.json", "w") as file:
    json.dump(posts, file, indent=4)

print("API data fetched successfully!")
print("Total posts:", len(posts))
print("First post title:", posts[0]["title"])
print("Data saved to API/posts.json")
