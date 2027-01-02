# Responsive image standard

## Scope

This standard applies to responsive raster images processed by Hugo. It distinguishes ordinary layout images from images intended for full-screen browsing, such as book covers and PDF page previews; adapt display sizes and rendered `sizes` values to each consuming site.

## Outcome

Raster images retain appropriate source detail, are generated for their expected display sizes, and are served responsively in WebP and JPEG formats. Full-screen images use source assets and candidates suited to large displays.

## Full-screen source images

- When extracting an existing RGB raster image for full-screen browsing, preserve its native format and native resolution. Do not convert or resize it as part of extraction.
- Do not use an extracted non-RGB raster as a native source. Treat it as generated imagery and convert it to WebP.
- If an extracted RGB raster is subsequently altered or re-encoded for another requirement, such as margin cropping, treat the result as generated imagery rather than a native extraction.
- Generate raster full-screen imagery from vector content, such as PDF text and vector artwork intended for raster delivery, and any non-RGB or otherwise altered/re-encoded extracted raster as a WebP source at quality 85. Preserve its aspect ratio and fit it without cropping or upscaling within a 3840×2400-pixel landscape box. Keep portrait content portrait; do not rotate the target box to portrait orientation.

## Responsive layout-image variants

- Determine each ordinary image's target display size in CSS pixels from the layout where it is used. Generate candidates from that expected size for each distinct display context rather than using arbitrary fixed widths.
- Generate candidates at the specified density scales relative to the target size. Preserve the source aspect ratio, do not upscale smaller source images, and deduplicate candidates when source dimensions limit multiple scales to the same size.
- Use Hugo's global `imaging.resampleFilter = 'CatmullRom'` setting for every resized, fitted, or filled image; do not override the filter in individual image operations.
- Generate JPEG variants only at 1× (quality 80).
- Generate WebP variants at these density scales and qualities:
  - 1×: quality 80
  - 1.5×: quality 75
  - 2×: quality 70
  - 3×: quality 60
- Set the image's `sizes` value to match its rendered layout size so the browser can select an appropriate candidate.

## Responsive full-screen variants

- For every full-screen source, make candidates for all target boxes below, regardless of whether the source is landscape or portrait. This lets desktop and phone layouts select from the same candidate set. Fit without cropping or upscaling, preserving the source orientation and aspect ratio; the boxes are maximum bounds, not forced output dimensions. “Horizontal” and “vertical” describe the target box, not a rotation of the source.
  - HD+ (vertical): 720×1600
  - FullHD (horizontal): 1920×1200
  - FullHD+ (vertical): 1080×2400
  - QHD (horizontal): 2560×1600
  - QHD+ (vertical): 1440×3200
  - 4K (horizontal): 3840×2400
- Omit a candidate when the source is too small to produce a distinct image at that target without upscaling; do not emit same-size duplicates. Include every remaining distinct candidate from both landscape and portrait phone target boxes.
- Generate WebP candidates at these quality settings:
  - HD+: quality 80
  - FullHD and FullHD+: quality 78
  - QHD and QHD+: quality 75
  - 4K: quality 72
- If a source WebP is already a 4K-fitted image for its aspect ratio, reference it directly as the largest candidate instead of generating a duplicate 4K WebP.
- Generate one horizontal FullHD JPEG fallback (maximum box 1920×1200) at quality 79 for non-JPEG sources, regardless of source orientation. Preserve the source aspect ratio without rotating or upscaling; this single fallback is for older desktop browsers. When the source is JPEG, retain that original JPEG as the fallback rather than creating another JPEG derivative.
- Preserve source aspect ratio and actual dimensions in candidate descriptors. Apply the source-size limit independently to every target box: do not upscale or emit same-size duplicates, and use the highest-resolution source or candidate available where a target cannot produce a distinct larger result.

## Markup

- For ordinary layout images, provide JPEG and WebP responsive variants, use WebP where supported and JPEG as the fallback, set the `<img>` default `src` to the 1× JPEG, and use the specified density candidates in the respective `srcset` values.
- For full-screen images, provide all distinct, source-size-eligible WebP candidates from both landscape and portrait phone target boxes, plus the applicable JPEG fallback, in ascending actual-width order. Point the gallery's source and dimension metadata at the largest available candidate; an already 4K-fitted WebP source is referenced directly.
- Keep eligible RGB extracted source images unchanged; generated WebP sources and responsive variants are derivatives.

## Acceptance criteria

- Unmodified RGB extracted full-screen raster sources retain their native format and resolution; non-RGB extracted, rasterized vector-derived, or subsequently altered/re-encoded full-screen sources are WebP quality 85 fitted within the landscape 3840×2400 box without rotating that box for portrait content.
- Ordinary responsive raster images use candidate dimensions derived from their layout and a `sizes` value that describes that layout.
- Every full-screen source can provide all distinct candidates from these target boxes, unless its source dimensions make a candidate redundant or require upscaling. Preserve the source aspect ratio within each box and use these WebP qualities:
  - HD+ (vertical): 720×1600, quality 80
  - FullHD (horizontal): 1920×1200, quality 78
  - FullHD+ (vertical): 1080×2400, quality 78
  - QHD (horizontal): 2560×1600, quality 75
  - QHD+ (vertical): 1440×3200, quality 75
  - 4K (horizontal): 3840×2400, quality 72
- A non-JPEG source gets one quality-79 JPEG fallback fitted within the horizontal FullHD box (1920×1200), regardless of source orientation, for older desktop browsers; a JPEG source remains its fallback.
- A WebP source already fitted to the 4K box for its aspect ratio is referenced directly, not re-encoded as another 4K WebP.
- All Hugo image resizing, fitting, and filling uses the global CatmullRom resampling filter.
- Ordinary layout JPEG and WebP candidates use only the specified density scales and qualities, without upscaling smaller sources; JPEG has no 2× candidate and WebP has no 4× candidate.
- Ordinary layout markup uses the 1× JPEG `src` and fallback `srcset`; full-screen markup exposes its available candidates in ascending actual-width order.