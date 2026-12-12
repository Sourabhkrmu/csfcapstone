import json

# Read GitHub profile JSON data
with open("API/github_profile.json", "r", encoding="utf-8") as file:
    profile = json.load(file)

print("GITHUB PROFILE")
print("--------------------")
print("Name:", profile.get("name"))
print("Username:", profile.get("login"))
print("Public Repositories:", profile.get("public_repos"))
print("Followers:", profile.get("followers"))

# Read JSONPlaceholder posts
with open("API/sample_posts.json", "r", encoding="utf-8") as file:
    posts = json.load(file)

print("\nJSONPLACEHOLDER API")
print("--------------------")
print("Total Posts:", len(posts))

if posts:
    print("\nFirst Post:")
    print("Title:", posts[0].get("title"))
    print("Body:", posts[0].get("body")) 