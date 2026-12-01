# API Interaction Summary

## 1. GitHub REST API

**Endpoint:** https://api.github.com/users/pr2teek

**Script:** github_profile.py

**Output:** github_profile.json

The script retrieves:
- Username
- Name
- Public repositories
- Followers
- Profile URL

### jq Extraction

Command:
`jq '{login, name, public_repos, followers, html_url}' API/github_profile.json`

## 2. JSONPlaceholder REST API

**Endpoint:** https://jsonplaceholder.typicode.com/posts

**Script:** fetch_posts.py

**Output:** posts.json

The script retrieves 100 posts and saves them as JSON.

### jq Extraction

Count all posts:
`jq 'length' API/posts.json`

Display the first post title:
`jq '.[0].title' API/posts.json`

## 3. Technologies Used

- Python 3
- REST APIs
- JSON
- jq
- urllib.request

## Author

Prateek Yadav

GitHub: https://github.com/pr2teek
