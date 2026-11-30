
# API Interaction Summary

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) allows two applications to communicate over the internet using HTTP requests. It commonly returns data in JSON format.

## 2. HTTP Status Codes

- **200 OK:** The request was successful.
- **404 Not Found:** The requested resource could not be found.

## 3. JQ Filter Used

Command:

`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

Explanation:

- `cat`: Displays file contents.
- `|`: Passes output to the next command.
- `jq`: Processes JSON data.
- `.name`: Extracts the GitHub user's name.
- `.public_repos`: Extracts the number of public repositories.
- `.followers`: Extracts the follower count.
- `.created_at`: Extracts the account creation date.

## 4. API Sources

- GitHub API: https://api.github.com/users/dhara99971-creator
- JSONPlaceholder: https://jsonplaceholder.typicode.com/posts
