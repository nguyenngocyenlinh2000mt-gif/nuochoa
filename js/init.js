/* ==========================================================================
   INITIALIZE PAGE MODULES
   ========================================================================== */
setActiveNavigation();
updateAuthUI();
renderCart();

if (heroEl && slides.length) {
  restartCarouselTimer();
}

if (homeFeaturedGrid) {
  renderHomeFeatured();
}

if (productGrid && filterPills) {
  initCatalogPage();
}

if (detailShowcase) {
  initDetailPage();
}

if (typeof initAdminPage === 'function' && document.body.dataset.page === 'admin') {
  initAdminPage();
}

observeReveals();
