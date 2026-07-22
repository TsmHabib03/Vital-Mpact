/**
 * Pure business logic: turns a BrandProfile into map URLs. No DOM access —
 * kept separate from LazyMap (the Component) so the URL-building logic is
 * unit-testable and reusable on its own.
 */
export class MapLinkService {
  static buildEmbedUrl(profile) {
    const query = encodeURIComponent(profile.address);
    return `https://www.google.com/maps?q=${query}&output=embed`;
  }

  static buildDirectionsUrl(profile) {
    const query = encodeURIComponent(profile.address);
    return `https://www.google.com/maps/dir/?api=1&destination=${query}`;
  }
}
