# Reading two public APIs

A REST API gives resources addresses that a program can request over HTTP. Here, GET retrieves a profile object or a list of posts. The server returns JSON, so a script can read fields directly without parsing a webpage.

## Requests observed on 4 December 2026

| Request | HTTP status | Result |
| --- | ---: | --- |
| GET https://api.github.com/users/vivan-rajput | 200 | GitHub returned a public profile object. |
| GET https://jsonplaceholder.typicode.com/posts | 200 | JSONPlaceholder returned an array of 100 sample posts. |
| GET https://jsonplaceholder.typicode.com/posts/999999 | 404 | The server could be reached, but the requested post did not exist. |

## Reproduce the requests

Run from the repository root. The two saved responses are a snapshot; the GitHub counts can change.

```sh
curl -fsSL https://api.github.com/users/vivan-rajput -o API/github_profile.json
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
curl -fsSL https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
jq length API/sample_posts.json
curl -sSL -o /dev/null -w '%{http_code}\n' https://jsonplaceholder.typicode.com/posts/999999
python3 API/summarize.py
```

The braces build a new object. Each label before a colon names an output field; the expression after it selects a value from the input. The leading dot means “the current JSON object.” Thus `repos:.public_repos` reads GitHub’s repository count and labels it `repos`. The other pairs copy the display name, follower count and account creation timestamp. The display name was JSON `null`; the separate login field was `vivan-rajput`.

The [four selected fields](selected_fields.json) show 4 public repositories and 0 followers at capture. For the posts array, `length` counts its elements. The [Python summary](python_output.txt) groups the 100 posts by userId and finds 10 authors with 10 posts each.
