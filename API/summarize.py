"""Summarize the two saved public responses. Run from any working directory."""
from collections import Counter
from pathlib import Path
import json

folder = Path(__file__).resolve().parent
profile = json.loads((folder / "github_profile.json").read_text(encoding="utf-8"))
posts = json.loads((folder / "sample_posts.json").read_text(encoding="utf-8"))
counts = Counter(post["userId"] for post in posts)
print(f"GitHub account: {profile['login']} | Public repositories: {profile['public_repos']}")
print(f"Posts: {len(posts)} | Distinct authors: {len(counts)}")
for author, total in sorted(counts.items()):
    print(f"User {author:2}: {total} posts")
