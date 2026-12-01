# Homestead landing page

A start page for homestead applications and services, built with
[Hugo](https://gohugo.io/) and the
[Bootstrap-BP Hugo Startpage theme](https://github.com/spech66/bootstrap-bp-hugo-startpage).
The service links are placeholders and all point to this repository.

## Run with Docker

```sh
docker build -t homestead-landing-page .
docker run --rm -p 8080:80 homestead-landing-page
```

Open <http://localhost:8080/>. The multi-stage build installs Hugo on Alpine,
downloads a pinned version of the theme, and serves the generated site with
Nginx.

## Customize

Edit `data/links.yml` to change the groups, service names, icons, and URLs.
The theme supports Font Awesome Free 5 icon names; see its documentation for
more options. Edit `hugo.toml` to change the heading and tagline, then rebuild
the image.
