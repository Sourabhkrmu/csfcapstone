# API Integration Summary

## 1. What is a REST API?

A REST API is a way for two software applications to communicate over the internet using HTTP. It lets a client request information from a server and receive a response, often in JSON format.

## 2. HTTP Status Codes

- **200 OK:** The request was successful and the server returned the requested data.
- **404 Not Found:** The server could not find the requested resource.

## 3. GitHub API

The GitHub REST API was used to retrieve public profile information.

Replace `<your-username>` with your actual GitHub username:
`https://api.github.com/users/<your-username>`

The response is saved in `github_profile.json`.

## 4. JSONPlaceholder API

The JSONPlaceholder API was used to retrieve sample posts:

`https://jsonplaceholder.typicode.com/posts`

The endpoint normally returns 100 sample posts. The response is saved in `sample_posts.json`.

## 5. jq Filter and Explanation

Command:

```bash
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json
```

- `.name` extracts the profile name.
- `.public_repos` extracts the number of public repositories.
- `.followers` extracts the follower count.
- `.created_at` extracts the account creation date.
- `{ ... }` creates a new JSON object containing only these selected fields.

`jq` is a command-line tool used to read, filter and format JSON data.
