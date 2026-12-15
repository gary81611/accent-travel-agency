/**
 * Public gallery order: newest photo first.
 *
 * Date precedence for each gallery photo:
 * 1. EXIF DateTimeOriginal, when the original upload still had it. The
 *    Squarespace "-1920w" copies have no EXIF, so those dates come from captions.
 * 2. A month and year written in the caption (including the "Septmber" typo).
 * 3. A year written in the caption, with the month left unknown.
 * 4. No date. Those photos stay at the end, in their previous display_order.
 *
 * Unknown months sit after every month-dated photo from the same year.
 * Unknown days sit after every day-dated photo from the same month.
 * Remaining ties keep the previous display_order. That avoids inventing a day.
 *
 * Database created_at and the millisecond prefix on newer filenames are upload
 * times, not when the photo was taken, so they are not used here.
 */

export type GalleryDateSource = "exif" | "caption-month" | "caption-year" | "unknown";

export type GalleryDate = {
  year: number | null;
  month: number | null;
  day: number | null;
  source: GalleryDateSource;
};

export type GalleryPhotoSortable = {
  storage_path: string;
  caption: string | null;
  display_order: number;
};

const MONTHS: Record<string, number> = {
  january: 1,
  february: 2,
  march: 3,
  april: 4,
  may: 5,
  june: 6,
  july: 7,
  august: 8,
  september: 9,
  septmber: 9,
  october: 10,
  november: 11,
  december: 12,
};

const MONTH_PATTERN = new RegExp(
  `\\b(${Object.keys(MONTHS).join("|")})\\s+(\\d{4})\\b`,
  "i",
);

/**
 * Capture dates read from EXIF DateTimeOriginal on the original files.
 * Australia/New Zealand Group 2's caption says March 2026; the file was taken
 * on 6 April 2026, so the capture date is the one used for ordering.
 */
const CAPTURED_ON: Record<string, { year: number; month: number; day: number }> = {
  "gallery/1796919680095-c7m3vyng07j.jpeg": { year: 2026, month: 12, day: 6 },
  "gallery/1794254339579-jqqlga13t6m.jpg": { year: 2026, month: 10, day: 30 },
  "gallery/1791926778976-6l30bv9dnys.jpeg": { year: 2026, month: 10, day: 6 },
  "gallery/1791048269264-gt6p8otmff.jpeg": { year: 2026, month: 9, day: 24 },
  "gallery/1791048301318-9jswlf4k8aj.jpeg": { year: 2026, month: 9, day: 6 },
  "gallery/1776878660289-35k5xifyb9m.jpeg": { year: 2026, month: 4, day: 6 },
  "gallery/1776878593856-pm7slvuhcld.jpeg": { year: 2026, month: 3, day: 23 },
};

function rank(value: number | null): number {
  return value ?? -1;
}

export function galleryPhotoDate(photo: {
  storage_path: string;
  caption: string | null;
}): GalleryDate {
  const captured = CAPTURED_ON[photo.storage_path];
  if (captured) {
    return { ...captured, source: "exif" };
  }

  const caption = photo.caption ?? "";
  const monthMatch = caption.match(MONTH_PATTERN);
  if (monthMatch) {
    return {
      year: Number(monthMatch[2]),
      month: MONTHS[monthMatch[1].toLowerCase()],
      day: null,
      source: "caption-month",
    };
  }

  const years = [...caption.matchAll(/\b(?:19|20)\d{2}\b/g)];
  if (years.length > 0) {
    return {
      year: Number(years[years.length - 1][0]),
      month: null,
      day: null,
      source: "caption-year",
    };
  }

  return { year: null, month: null, day: null, source: "unknown" };
}

export function sortGalleryPhotosNewestFirst<T extends GalleryPhotoSortable>(photos: T[]): T[] {
  return [...photos].sort((a, b) => {
    const left = galleryPhotoDate(a);
    const right = galleryPhotoDate(b);
    const byYear = rank(right.year) - rank(left.year);
    if (byYear !== 0) return byYear;
    const byMonth = rank(right.month) - rank(left.month);
    if (byMonth !== 0) return byMonth;
    const byDay = rank(right.day) - rank(left.day);
    if (byDay !== 0) return byDay;
    return a.display_order - b.display_order;
  });
}
