# API Interaction Summary

**Author:** Abhinav Pal · B.Tech CSE · K.R. Mangalam University  
**Course:** CSE103 — Developer Ecosystem Portfolio  
**Date:** 5 December 2026

---

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) is a way for
two programs to exchange data over HTTP using standard methods such as `GET`, `POST`, `PUT`,
and `DELETE`. Each resource is identified by a URL, and the server returns a representation
of that resource, usually in JSON. REST APIs are stateless, which means every request contains
all the information needed to process it, making them simple to scale and easy to consume from
scripts, browsers, and mobile apps.

---

## 2. HTTP status codes observed

| Code | Meaning | What it means in this lab |
|------|---------|---------------------------|
| **200 OK** | The request succeeded and the server returned the requested representation. | `curl https://api.github.com/users/Abhinav-Pal-3005` and the JSONPlaceholder `/posts` request both returned `200`, so the JSON files were saved successfully. |
| **404 Not Found** | The server could not find a resource at the requested URL. | A request to a misspelled username or endpoint (for example `/users/Abhinav-Pal-3005-typo`) returns `404`, which tells the client that the resource does not exist rather than that the server failed. |

Other common codes worth knowing: `201 Created` after a successful `POST`, `301 Moved
Permanently` for redirects, `401 Unauthorized` for missing credentials, `403 Forbidden` for
insufficient permissions, and `500 Internal Server Error` for a server-side failure.

---

## 3. The `jq` filter used

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' \
  API/github_profile.json
```

| Part | Meaning |
|------|---------|
| `jq` | Command-line JSON processor. It reads JSON and applies a filter. |
| `'{ ... }'` | Builds a new JSON object from selected fields. |
| `name:.name` | Creates a key called `name` and copies the value of the input field `.name`. |
| `repos:.public_repos` | Renames `.public_repos` to `repos` for a shorter, clearer output. |
| `followers:.followers` | Copies the follower count. |
| `joined:.created_at` | Copies the account creation timestamp. |

The same pattern can rename, reshape, filter, and summarise API responses without writing a
full program. For example, `jq length` counts the number of posts in the JSONPlaceholder
response, and `jq '.[0]'` prints the first post.

---

## 4. Commands and results

```bash
# B1 — Fetch the GitHub profile
curl -sS https://api.github.com/users/Abhinav-Pal-3005 \
  -o API/github_profile.json

# B2 — Extract four fields
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' \
  API/github_profile.json

# B3 — Fetch 100 sample posts
curl -sS https://jsonplaceholder.typicode.com/posts \
  -o API/sample_posts.json
jq length API/sample_posts.json
```

**Result:**

```json
{
  "name": "Abhinav Pal",
  "repos": 5,
  "followers": 0,
  "joined": "2026-07-29T08:55:55Z"
}
```

```text
100
```

The GitHub response is stored in `API/github_profile.json`; the JSONPlaceholder response is
stored in `API/sample_posts.json`; the extracted fields and post count are stored in
`API/github_profile_summary.txt` and `API/posts_count.txt`.
