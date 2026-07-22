/**
 * Single source of truth for the brand facts that JS behavior — not just
 * markup — needs to read. Content that's purely presentational stays in
 * index.html; this model exists only for the data that a Service/Component
 * actually computes something from (the map link).
 */
export const BrandProfile = Object.freeze({
  name: 'Vital Mpact',
  phone: '+639173181838',
  email: 'vmsportsfitness@gmail.com',
  address: 'Vital Mpact, 57 P. Tuazon Blvd., Brgy. San Martin de Porres, Cubao, Quezon City, Philippines 1111',
});
