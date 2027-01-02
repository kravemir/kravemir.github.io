# Image interactions

- Apply the [responsive image standard](../shared/web-quality/responsive-image-standard.md) to every responsive raster image processed by Hugo; every lightboxed image is full-screen imagery under that standard, regardless of subject or display context.
- Use self-hosted PhotoSwipe v5.4.4 for all links to site-hosted full-size images; render local page-bundle Markdown images as full-size links too, group linked images by page so swipe navigation works, and preserve the original image links as no-JavaScript fallbacks.
- Keep local SVG assets as SVG instead of generating raster derivatives; link them directly in PhotoSwipe and extract dimensions from the root `width` and `height` attributes, using the `viewBox` dimensions when either is missing.