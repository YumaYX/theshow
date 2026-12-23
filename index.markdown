---
layout: default
---

[theshow repository](https://github.com/YumaYX/theshow/)

# theshow

{% assign categories = site.categories | sort %}

{% for category in categories %}

## {{ category[0] }}

{% assign posts = category[1] | sort: "date" %}

{% for post in posts %}

### [{{ post.title }}]({{ post.url | relative_url }})

{{ post.date | date: "%Y-%m-%d" }}

{{ post.excerpt | strip_html | truncate: 120 }}

{% endfor %}

---

{% endfor %}
