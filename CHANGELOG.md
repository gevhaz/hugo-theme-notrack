# Changelog

## [Unreleased]

### Added

- `params.logo` shows a logo before the heading at the top of every page, or
  instead of it with `logoOnly`.
- Text in the `_index.md` of the blog, the archive and the tags and categories
  pages is shown above the list.
- The theme's fonts cover Latin beyond Western European languages, Greek,
  Cyrillic, Armenian, Georgian, Hebrew and Thai. A page downloads only the
  parts it uses. See "Fonts" in the README.
- Every page has a Content Security Policy, so that your visitors' browsers
  load nothing from other sites unless you allow it.
- Pages have Open Graph tags, so that a link to them shows a title, a
  description and an image in chat apps and on social networks. See "How to
  choose what links to your pages look like" in the README.
- A post can end with a link that starts an email to you about it. See "How
  to let readers reply to posts" in the README.

### Breaking

- The font files under `static/fonts` are replaced by smaller ones with other
  names, e.g. `FreeSerif-latin.woff2`. A site whose own CSS refers to one of
  the old files has to host a copy of it.
- What a page loads from another site, e.g. an image that is linked to where
  it is or the player of Hugo's `youtube` shortcode, is no longer shown until
  you allow the site. See "How to load content from other sites" in the
  README.
- The icons of the social links are SVG files that are written into the
  page, and the Font Awesome stylesheet and fonts are no longer part of the
  theme. In your own `data/notrack/social.yaml`, `icon.class` is replaced by
  `icon`, the name of a file in `assets/icons`. See "How to change or add
  social sites" in the README. Font Awesome classes in your own content,
  e.g. `<i class="fa-solid fa-house">`, no longer show an icon.

## [1.4.0] - 2026-11-07

### Added

- German translation.
- Social links to 27 more sites, e.g. Bluesky, Pixelfed, PeerTube, Codeberg,
  PyPI and arXiv, and to Gitea and Forgejo on any server. `fediverse` links to
  profiles on servers like Misskey or GoToSocial.
- Social sites can be changed or added in your site's own
  `data/notrack/social.yaml`. See "How to change or add social sites" in the
  README.
- Unknown keys in `params.social`, e.g. misspelled ones, give a warning when
  building.
- `params.author` can be a table with `name` and `email`, which puts your
  email address in RSS feeds. See the README.

### Breaking

- Disqus comments are removed because it's unethical to have your users load
  Disqus code. Disqus has been deprecated for some time already. I will be
  looking at other commenting solutions. Open an issue if this breaks
  anything.
- `mastodon` takes a full handle like `@user@example.org`, so that the link
  goes to your server. A value without a server fails the build.
- `googlescholar` takes only the profile ID, without `user=`.
- `skype`, `vine`, `foursquare`, `youtubelegacy` and `youtubecustom` are
  removed. For YouTube, use `youtube` with the channel's handle.

## [1.3.0] - 2026-11-02

### Added

- The theme's text, like "Posted:" and "Read more...", can be translated in
  your site's translation files.
- `dateFormat` sets how post dates are shown, e.g. `:date_long`, with month
  names in the language of your `locale`.
- The taxonomy buttons at the top of the blog show the title of the
  taxonomy's page, which you can set in e.g. `content/categories/_index.md`.
- The standard edition of Hugo is enough. The extended edition is no longer
  needed.

### Breaking

- Hugo 0.158.0 or newer is required.
- RSS feeds use Hugo's built-in template. The home feed, `/index.xml`, now
  lists all pages, e.g. your resume, not only blog posts. The RSS social link
  points to the feed of the first section in `mainSections`, e.g.
  `/blog/index.xml`.

## [1.2.0] - 2026-10-25

### Added

- The theme builds with recent Hugo versions, which no longer have
  `.Site.Author`.

## [1.1.0] - 2025-04-08

### Added

- The RSS social link works on sites served from a subdirectory, e.g.
  `https://example.org/blog/`.

## [1.0.0] - 2025-03-04

There is no changelog for this release and the ones before it.

[Unreleased]: https://github.com/gevhaz/hugo-theme-notrack/compare/v1.4.0...HEAD
[1.4.0]: https://github.com/gevhaz/hugo-theme-notrack/compare/v1.3.0...v1.4.0
[1.3.0]: https://github.com/gevhaz/hugo-theme-notrack/compare/v1.2.0...v1.3.0
[1.2.0]: https://github.com/gevhaz/hugo-theme-notrack/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/gevhaz/hugo-theme-notrack/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/gevhaz/hugo-theme-notrack/releases/tag/v1.0.0
