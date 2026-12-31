---
layout: default
---

# theshow

Linuxサーバーを中心としたインフラ技術について、構築・検証した内容をまとめる。GitHubレポジトリは[こちら - theshow](https://github.com/YumaYX/theshow/)。


{% assign categories = site.categories | sort %}

{% for category in categories %}

## {{ category[0] }}

{% assign posts = category[1] | sort: "date" %}

{% for post in posts %}
### [{{ post.title }}]({{ post.url | relative_url }})
{% endfor %}

{% endfor %}

## Link

[GitHub Page](https://yumayx.github.io/)
