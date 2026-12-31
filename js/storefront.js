/* Chức năng cửa hàng đa trang */
const DEFAULT_PERFUMES = window.MaisonAuraData.defaultPerfumes;
const formatVND = (amount) => new Intl.NumberFormat('vi-VN').format(amount) + '₫';
const ITEMS_PER_PAGE = 4;

/* Trạng thái dùng chung của cửa hàng */
const state = {
  currentSlide: 0,
  slideTimer: null,
  isCarouselPaused: false,
  filter: 'all',
  sort: 'featured',
  searchQuery: '',
  currentPage: 1,
  selectedProductId: 'midnight-oud',
  selectedVolumeIndex: 1,
  detailQty: 1,
  activeTab: 'story',
  cart: JSON.parse(localStorage.getItem('maison_aura_cart') || '[]'),
  giftWrap: false
};

/* Tham chiếu đến các thành phần HTML (một số phần tử chỉ tồn tại ở từng trang riêng) */
const pageCurtain = document.getElementById('pageCurtain');
const siteHeader = document.getElementById('siteHeader');
const searchToggle = document.getElementById('searchToggle');
const searchDrawer = document.getElementById('searchDrawer');
const searchForm = document.getElementById('searchForm');
const searchInput = document.getElementById('searchInput');
const searchClear = document.getElementById('searchClear');
const mobileMenuBtn = document.getElementById('mobileMenuBtn');
const mobileNav = document.getElementById('mobileNav');

const heroEl = document.getElementById('hero');
const slides = Array.from(document.querySelectorAll('.carousel-slide'));
const dots = Array.from(document.querySelectorAll('.carousel-dot'));
const prevSlideBtn = document.getElementById('prevSlideBtn');
const nextSlideBtn = document.getElementById('nextSlideBtn');

const homeFeaturedGrid = document.getElementById('homeFeaturedGrid');

const filterPills = document.getElementById('filterPills');
const sortSelect = document.getElementById('sortSelect');
const productGrid = document.getElementById('productGrid');
const catalogPagination = document.getElementById('catalogPagination');
const catalogRangeText = document.getElementById('catalogRangeText');

const spotlightSwitcher = document.getElementById('spotlightSwitcher');
const detailShowcase = document.getElementById('detailShowcase');
const detailBreadcrumbName = document.getElementById('detailBreadcrumbName');
const detailMainImg = document.getElementById('detailMainImg');
const detailBadge = document.getElementById('detailBadge');
const detailConcentration = document.getElementById('detailConcentration');
const detailThumbs = document.getElementById('detailThumbs');
const detailFamily = document.getElementById('detailFamily');
const detailRating = document.getElementById('detailRating');
const detailTitle = document.getElementById('detailTitle');
const detailTagline = document.getElementById('detailTagline');
const detailPrice = document.getElementById('detailPrice');
const volumeOptions = document.getElementById('volumeOptions');
const pyramidList = document.getElementById('pyramidList');
const longevityText = document.getElementById('longevityText');
const longevityFill = document.getElementById('longevityFill');
const sillageText = document.getElementById('sillageText');
const sillageFill = document.getElementById('sillageFill');
const detailQtyMinus = document.getElementById('detailQtyMinus');
const detailQtyPlus = document.getElementById('detailQtyPlus');
const detailQtyVal = document.getElementById('detailQtyVal');
const detailAddToCartBtn = document.getElementById('detailAddToCartBtn');
const infoTabPanel = document.getElementById('infoTabPanel');
const infoTabBtns = Array.from(document.querySelectorAll('.info-tab-btn'));
const relatedPerfumesGrid = document.getElementById('relatedPerfumesGrid');

const cartOpenBtn = document.getElementById('cartOpenBtn');
const cartCloseBtn = document.getElementById('cartCloseBtn');
const cartBackdrop = document.getElementById('cartBackdrop');
const cartDrawer = document.getElementById('cartDrawer');
const cartCount = document.getElementById('cartCount');
const cartItemLabel = document.getElementById('cartItemLabel');
const cartItemsList = document.getElementById('cartItemsList');
const cartSubtotal = document.getElementById('cartSubtotal');
const freeShipText = document.getElementById('freeShipText');
const freeShipBar = document.getElementById('freeShipBar');
const giftWrapCheck = document.getElementById('giftWrapCheck');
const checkoutBtn = document.getElementById('checkoutBtn');
const toastContainer = document.getElementById('toastContainer');
const newsletterForm = document.getElementById('newsletterForm');

/* ==========================================================================
   1. MÀN HÌNH CHỜ, ĐIỀU HƯỚNG TRANG VÀ HIỆU ỨNG CUỘN
   ========================================================================== */
function setActiveNavigation() {
  const currentPage = document.body.dataset.page || 'home';
  document.querySelectorAll('[data-nav]').forEach((link) => {
    link.classList.toggle('active', link.dataset.nav === currentPage);
  });
}

function hidePageCurtain() {
  if (!pageCurtain) return;
  setTimeout(() => {
    pageCurtain.classList.add('is-hidden');
  }, 380);
}

if (document.readyState === 'complete') {
  hidePageCurtain();
} else {
  window.addEventListener('load', hidePageCurtain, { once: true });
}

window.addEventListener('scroll', () => {
  if (siteHeader) {
    siteHeader.classList.toggle('is-scrolled', window.scrollY > 24);
  }
});

const scrollObserver = new IntersectionObserver(
  (entries) => {
    entries.forEach((entry) => {
      if (entry.isIntersecting) {
        entry.target.classList.add('is-visible');
        scrollObserver.unobserve(entry.target);
      }
    });
  },
  { threshold: 0.14 }
);

function observeReveals() {
  document.querySelectorAll('.reveal-on-scroll, .product-card').forEach((el) => {
    if (!el.classList.contains('is-visible')) {
      scrollObserver.observe(el);
    }
  });
}

/* ==========================================================================
   2. BĂNG CHUYỂN ẢNH TRANG CHỦ
   ========================================================================== */
function goToSlide(index) {
  const total = slides.length;
  if (!total) return;
  state.currentSlide = (index + total) % total;

  slides.forEach((slide, idx) => {
    slide.classList.toggle('is-active', idx === state.currentSlide);
  });

  dots.forEach((dot, idx) => {
    dot.classList.toggle('is-active', idx === state.currentSlide);
    const bar = dot.querySelector('.dot-progress i');
    if (bar) {
      bar.style.animation = 'none';
      void bar.offsetWidth;
      bar.style.animation = '';
    }
  });

  restartCarouselTimer();
}

function restartCarouselTimer() {
  clearInterval(state.slideTimer);
  if (!state.isCarouselPaused && heroEl && slides.length) {
    state.slideTimer = setInterval(() => {
      goToSlide(state.currentSlide + 1);
    }, 6500);
  }
}

if (heroEl && slides.length) {
  if (prevSlideBtn) prevSlideBtn.addEventListener('click', () => goToSlide(state.currentSlide - 1));
  if (nextSlideBtn) nextSlideBtn.addEventListener('click', () => goToSlide(state.currentSlide + 1));

  dots.forEach((dot) => {
    dot.addEventListener('click', () => {
      goToSlide(Number(dot.dataset.index));
    });
  });

  heroEl.addEventListener('mouseenter', () => {
    state.isCarouselPaused = true;
    heroEl.classList.add('is-paused');
    clearInterval(state.slideTimer);
  });

  heroEl.addEventListener('mouseleave', () => {
    state.isCarouselPaused = false;
    heroEl.classList.remove('is-paused');
    restartCarouselTimer();
  });

  let touchStartX = 0;
  heroEl.addEventListener('touchstart', (e) => {
    touchStartX = e.changedTouches[0].screenX;
  }, { passive: true });

  heroEl.addEventListener('touchend', (e) => {
    const diff = e.changedTouches[0].screenX - touchStartX;
    if (Math.abs(diff) > 45) {
      goToSlide(diff < 0 ? state.currentSlide + 1 : state.currentSlide - 1);
    }
  });
}

/* ==========================================================================
   3. DỰNG THẺ SẢN PHẨM DÙNG CHUNG & TRANG BỘ SƯU TẬP CÓ PHÂN TRANG
   ========================================================================== */
function buildProductCardHTML(p, idx) {
  const defaultPrice = formatVND((p.volumes[1] || p.volumes[0]).price);
  return `
    <article class="product-card" style="--card-delay: ${idx * 85}ms" data-id="${p.id}">
      <div class="card-media">
        <span class="card-badge">${p.badge}</span>
        <span class="card-conc-tag">${p.concentration.split('•')[0].trim()}</span>
        <a href="chi-tiet.html?id=${encodeURIComponent(p.id)}" aria-label="Xem ${p.name}">
          <img src="${p.image}" alt="${p.name}" loading="lazy" />
        </a>
        <div class="card-hover-actions">
          <a href="chi-tiet.html?id=${encodeURIComponent(p.id)}" class="card-action-btn inspect">Xem tầng hương</a>
          <button type="button" class="card-action-btn quick-add" data-quick-add="${p.id}">+ Thêm 50ml</button>
        </div>
      </div>
      <div class="card-body">
        <span class="card-family">${p.familyLabel}</span>
        <h3 class="card-title"><a href="chi-tiet.html?id=${encodeURIComponent(p.id)}">${p.name}</a></h3>
        <p class="card-notes">${p.notesSummary}</p>
        <div class="card-footer">
          <span class="card-price">${defaultPrice} <small>/ 50ml</small></span>
          <span class="card-rating">★ ${p.rating} (${p.reviews})</span>
        </div>
      </div>
    </article>
  `;
}

function bindQuickAddButtons(container) {
  if (!container) return;
  container.querySelectorAll('[data-quick-add]').forEach((btn) => {
    btn.addEventListener('click', () => {
      addToCart(btn.dataset.quickAdd, 1, 1);
    });
  });

  requestAnimationFrame(() => {
    observeReveals();
    setTimeout(() => {
      container.querySelectorAll('.product-card').forEach((card) => {
        const rect = card.getBoundingClientRect();
        if (rect.top < window.innerHeight + 140) {
          card.classList.add('is-visible');
        }
      });
    }, 40);
  });
}

function renderHomeFeatured() {
  if (!homeFeaturedGrid) return;
  const featured = PERFUMES.slice(0, 4);
  homeFeaturedGrid.innerHTML = featured.map((p, idx) => buildProductCardHTML(p, idx)).join('');
  bindQuickAddButtons(homeFeaturedGrid);
}

function getFilteredProducts() {
  let list = [...PERFUMES];

  if (state.filter !== 'all') {
    list = list.filter((p) => p.family === state.filter);
  }

  if (state.searchQuery.trim()) {
    const q = state.searchQuery.trim().toLowerCase();
    list = list.filter(
      (p) =>
        p.name.toLowerCase().includes(q) ||
        p.notesSummary.toLowerCase().includes(q) ||
        p.familyLabel.toLowerCase().includes(q) ||
        p.subtitle.toLowerCase().includes(q)
    );
  }

  switch (state.sort) {
    case 'price-asc':
      list.sort((a, b) => (a.volumes[1] || a.volumes[0]).price - (b.volumes[1] || b.volumes[0]).price);
      break;
    case 'price-desc':
      list.sort((a, b) => (b.volumes[1] || b.volumes[0]).price - (a.volumes[1] || a.volumes[0]).price);
      break;
    case 'longevity':
      list.sort((a, b) => b.longevityScore - a.longevityScore);
      break;
    default:
      break;
  }

  return list;
}

function renderPagination(totalItems) {
  if (!catalogPagination) return;
  const totalPages = Math.max(1, Math.ceil(totalItems / ITEMS_PER_PAGE));
  if (state.currentPage > totalPages) state.currentPage = totalPages;

  if (totalItems === 0 || totalPages <= 1) {
    catalogPagination.innerHTML = '';
    return;
  }

  let html = `
    <button type="button" class="page-btn" data-page="${state.currentPage - 1}" ${state.currentPage === 1 ? 'disabled' : ''}>
      ← Trang trước
    </button>
  `;

  for (let i = 1; i <= totalPages; i++) {
    html += `
      <button type="button" class="page-btn ${i === state.currentPage ? 'is-active' : ''}" data-page="${i}" aria-current="${i === state.currentPage ? 'page' : 'false'}">
        ${i}
      </button>
    `;
  }

  html += `
    <button type="button" class="page-btn" data-page="${state.currentPage + 1}" ${state.currentPage === totalPages ? 'disabled' : ''}>
      Trang sau →
    </button>
  `;

  catalogPagination.innerHTML = html;

  catalogPagination.querySelectorAll('[data-page]').forEach((btn) => {
    btn.addEventListener('click', () => {
      const targetPage = Number(btn.dataset.page);
      if (targetPage < 1 || targetPage > totalPages || targetPage === state.currentPage) return;
      state.currentPage = targetPage;
      renderProducts();
      const catalogSection = document.getElementById('products');
      if (catalogSection) catalogSection.scrollIntoView({ behavior: 'smooth', block: 'start' });
    });
  });
}

function renderProducts() {
  if (!productGrid) return;
  const items = getFilteredProducts();
  const totalItems = items.length;
  const totalPages = Math.max(1, Math.ceil(totalItems / ITEMS_PER_PAGE));
  if (state.currentPage > totalPages) state.currentPage = 1;

  const startIdx = (state.currentPage - 1) * ITEMS_PER_PAGE;
  const pageItems = items.slice(startIdx, startIdx + ITEMS_PER_PAGE);

  if (catalogRangeText) {
    if (totalItems === 0) {
      catalogRangeText.textContent = 'Không tìm thấy sản phẩm phù hợp';
    } else {
      catalogRangeText.textContent = `Đang hiển thị ${startIdx + 1}–${startIdx + pageItems.length} trên ${totalItems} sản phẩm (Trang ${state.currentPage}/${totalPages})`;
    }
  }

  if (totalItems === 0) {
    productGrid.innerHTML = `
      <div style="grid-column: 1 / -1; text-align: center; padding: 56px 20px; background: #fff; border-radius: 14px; border: 1px solid var(--border-soft);">
        <p style="font-family: var(--font-serif); font-size: 1.5rem; margin-bottom: 8px;">Không tìm thấy mùi hương phù hợp</p>
        <p style="color: var(--text-muted); font-size: 0.9rem; margin-bottom: 18px;">Thử xóa bộ lọc hoặc tìm theo nốt hương như "Trầm", "Hồng", "Cam".</p>
        <button class="btn btn-dark" onclick="resetCatalogFilters()">Xem tất cả sản phẩm</button>
      </div>
    `;
    renderPagination(0);
    return;
  }

  productGrid.innerHTML = pageItems.map((p, idx) => buildProductCardHTML(p, idx)).join('');
  bindQuickAddButtons(productGrid);
  renderPagination(totalItems);
}

window.resetCatalogFilters = function () {
  state.filter = 'all';
  state.searchQuery = '';
  state.currentPage = 1;
  if (searchInput) searchInput.value = '';
  if (filterPills) {
    filterPills.querySelectorAll('.filter-pill').forEach((btn) => {
      btn.classList.toggle('is-active', btn.dataset.filter === 'all');
    });
  }
  renderProducts();
};

function initCatalogPage() {
  const allBtn = filterPills.querySelector('[data-filter="all"]');
  if (allBtn) allBtn.textContent = `Tất cả (${PERFUMES.length})`;

  const params = new URLSearchParams(window.location.search);
  const urlFilter = params.get('filter');
  const urlQuery = params.get('q');

  if (urlFilter && ['all', 'woody', 'floral', 'citrus', 'amber'].includes(urlFilter)) {
    state.filter = urlFilter;
    filterPills.querySelectorAll('.filter-pill').forEach((b) => {
      b.classList.toggle('is-active', b.dataset.filter === urlFilter);
    });
  }

  if (urlQuery) {
    state.searchQuery = urlQuery;
    if (searchInput) searchInput.value = urlQuery;
  }

  filterPills.addEventListener('click', (e) => {
    const btn = e.target.closest('.filter-pill');
    if (!btn) return;
    state.filter = btn.dataset.filter;
    state.currentPage = 1;
    filterPills.querySelectorAll('.filter-pill').forEach((b) => b.classList.remove('is-active'));
    btn.classList.add('is-active');
    renderProducts();
  });

  if (sortSelect) {
    sortSelect.addEventListener('change', (e) => {
      state.sort = e.target.value;
      state.currentPage = 1;
      renderProducts();
    });
  }

  renderProducts();
}

/* Mở, đóng và xử lý thanh tìm kiếm trên mọi trang */
if (searchToggle && searchDrawer) {
  searchToggle.addEventListener('click', () => {
    const isOpen = searchDrawer.classList.toggle('is-open');
    searchDrawer.setAttribute('aria-hidden', String(!isOpen));
    if (isOpen && searchInput) searchInput.focus();
  });
}

if (searchClear && searchDrawer) {
  searchClear.addEventListener('click', () => {
    searchDrawer.classList.remove('is-open');
    searchDrawer.setAttribute('aria-hidden', 'true');
    state.searchQuery = '';
    state.currentPage = 1;
    if (searchInput) searchInput.value = '';
    if (productGrid) renderProducts();
  });
}

if (searchForm && searchInput) {
  searchForm.addEventListener('submit', (e) => {
    e.preventDefault();
    const q = searchInput.value.trim();
    if (document.body.dataset.page === 'products' && productGrid) {
      state.searchQuery = q;
      state.currentPage = 1;
      renderProducts();
    } else {
      window.location.href = `san-pham.html${q ? '?q=' + encodeURIComponent(q) : ''}`;
    }
  });

  searchInput.addEventListener('input', (e) => {
    if (document.body.dataset.page === 'products' && productGrid) {
      state.searchQuery = e.target.value;
      state.currentPage = 1;
      renderProducts();
    }
  });
}

/* ==========================================================================
   4. TRANG CHI TIẾT SẢN PHẨM VÀ THÁP TẦNG HƯƠNG
   ========================================================================== */
function renderSpotlightSwitcher() {
  if (!spotlightSwitcher) return;
  spotlightSwitcher.innerHTML = PERFUMES.map(
    (p) => `
      <button type="button" class="switcher-pill ${p.id === state.selectedProductId ? 'is-active' : ''}" data-switch-id="${p.id}">
        ${p.name}
      </button>
    `
  ).join('');

  spotlightSwitcher.querySelectorAll('.switcher-pill').forEach((btn) => {
    btn.addEventListener('click', () => selectProductDetail(btn.dataset.switchId));
  });
}

function renderRelatedPerfumes(currentId) {
  if (!relatedPerfumesGrid) return;
  const others = PERFUMES.filter((p) => p.id !== currentId).slice(0, 4);
  relatedPerfumesGrid.innerHTML = others.map((p, idx) => buildProductCardHTML(p, idx)).join('');
  bindQuickAddButtons(relatedPerfumesGrid);
}

function selectProductDetail(productId) {
  const product = PERFUMES.find((p) => p.id === productId);
  if (!product || !detailShowcase) return;

  state.selectedProductId = productId;
  state.detailQty = 1;
  if (detailQtyVal) detailQtyVal.textContent = '1';

  // Cập nhật URL không tải lại trang
  if (window.history && window.history.replaceState) {
    const url = new URL(window.location.href);
    url.searchParams.set('id', productId);
    window.history.replaceState({}, '', url.toString());
  }

  detailShowcase.classList.add('is-switching');
  setTimeout(() => {
    updateDetailDOM(product);
    detailShowcase.classList.remove('is-switching');
  }, 210);

  renderSpotlightSwitcher();
  renderRelatedPerfumes(productId);
}

function updateDetailDOM(product) {
  if (!detailShowcase || !product) return;
  if (detailBreadcrumbName) detailBreadcrumbName.textContent = product.name;
  document.title = `${product.name} — MAISON AURA`;

  detailMainImg.src = product.image;
  detailMainImg.alt = product.name;
  detailBadge.textContent = product.badge;
  detailConcentration.textContent = product.concentration;
  detailFamily.textContent = `Nhóm hương: ${product.familyLabel}`;
  detailRating.textContent = `★ ${product.rating} (${product.reviews} đánh giá)`;
  detailTitle.textContent = product.name;
  detailTagline.textContent = product.subtitle;

  detailThumbs.innerHTML = product.gallery
    .map(
      (g, idx) => `
        <button type="button" class="thumb-btn ${idx === 0 ? 'is-active' : ''}" data-thumb-src="${g.src}">
          <img src="${g.src}" alt="${product.name} - ${g.caption}" />
          <span class="thumb-caption">${g.caption}</span>
        </button>
      `
    )
    .join('');

  detailThumbs.querySelectorAll('.thumb-btn').forEach((btn) => {
    btn.addEventListener('click', () => {
      detailThumbs.querySelectorAll('.thumb-btn').forEach((b) => b.classList.remove('is-active'));
      btn.classList.add('is-active');
      detailMainImg.style.opacity = '0';
      setTimeout(() => {
        detailMainImg.src = btn.dataset.thumbSrc;
        detailMainImg.style.opacity = '1';
      }, 180);
    });
  });

  renderVolumeButtons(product);
  updateDetailPrice(product);

  const tiers = [
    { label: 'Hương Đầu', sub: product.pyramid.top.time, notes: product.pyramid.top.notes, delay: '0ms' },
    { label: 'Hương Giữa', sub: product.pyramid.heart.time, notes: product.pyramid.heart.notes, delay: '90ms' },
    { label: 'Hương Cuối', sub: product.pyramid.base.time, notes: product.pyramid.base.notes, delay: '180ms' }
  ];

  pyramidList.innerHTML = tiers
    .map(
      (t) => `
        <div class="pyramid-tier" style="--tier-delay: ${t.delay}">
          <div class="tier-label">
            <strong>${t.label}</strong>
            <span>${t.sub}</span>
          </div>
          <div class="tier-notes">
            ${t.notes.map((n) => `<span class="note-chip">${n}</span>`).join('')}
          </div>
        </div>
      `
    )
    .join('');

  longevityText.textContent = product.longevityLabel;
  sillageText.textContent = product.sillageLabel;
  longevityFill.style.width = '0%';
  sillageFill.style.width = '0%';
  requestAnimationFrame(() => {
    setTimeout(() => {
      longevityFill.style.width = `${product.longevityScore}%`;
      sillageFill.style.width = `${product.sillageScore}%`;
    }, 60);
  });

  renderInfoTab(product);
}

function renderVolumeButtons(product) {
  if (!volumeOptions) return;
  volumeOptions.innerHTML = product.volumes
    .map(
      (v, idx) => `
        <button type="button" class="volume-btn ${idx === state.selectedVolumeIndex ? 'is-active' : ''}" data-vol-idx="${idx}">
          <strong>${v.ml}ml</strong>
          <span>${formatVND(v.price)}</span>
        </button>
      `
    )
    .join('');

  volumeOptions.querySelectorAll('.volume-btn').forEach((btn) => {
    btn.addEventListener('click', () => {
      state.selectedVolumeIndex = Number(btn.dataset.volIdx);
      volumeOptions.querySelectorAll('.volume-btn').forEach((b) => b.classList.remove('is-active'));
      btn.classList.add('is-active');
      updateDetailPrice(product);
    });
  });
}

function updateDetailPrice(product) {
  if (!detailPrice) return;
  const vol = product.volumes[state.selectedVolumeIndex] || product.volumes[1];
  detailPrice.textContent = formatVND(vol.price);
  detailPrice.classList.remove('is-popping');
  void detailPrice.offsetWidth;
  detailPrice.classList.add('is-popping');
}

function renderInfoTab(product) {
  if (!infoTabPanel) return;
  let html = '';
  if (state.activeTab === 'story') {
    html = `<p>${product.story}</p>`;
  } else if (state.activeTab === 'specs') {
    html = `
      <div class="specs-grid">
        <div><strong>Xuất xứ tinh dầu:</strong> ${product.specs.origin}</div>
        <div><strong>Phong cách:</strong> ${product.specs.gender}</div>
        <div><strong>Thời điểm lý tưởng:</strong> ${product.specs.season}</div>
        <div><strong>Quy trình ủ:</strong> ${product.specs.aging}</div>
        <div style="grid-column: 1 / -1;"><strong>Thành phần chính:</strong> ${product.specs.ingredients}</div>
      </div>
    `;
  } else {
    html = `<p>${product.care}</p>`;
  }

  infoTabPanel.style.animation = 'none';
  void infoTabPanel.offsetWidth;
  infoTabPanel.style.animation = '';
  infoTabPanel.innerHTML = html;
}

function initDetailPage() {
  const params = new URLSearchParams(window.location.search);
  const urlId = params.get('id');
  const initialProduct = PERFUMES.find((p) => p.id === urlId) || PERFUMES[0];
  if (!initialProduct) return;

  state.selectedProductId = initialProduct.id;
  renderSpotlightSwitcher();
  updateDetailDOM(initialProduct);
  renderRelatedPerfumes(initialProduct.id);

  infoTabBtns.forEach((btn) => {
    btn.addEventListener('click', () => {
      state.activeTab = btn.dataset.tab;
      infoTabBtns.forEach((b) => {
        const active = b === btn;
        b.classList.toggle('is-active', active);
        b.setAttribute('aria-selected', String(active));
      });
      const product = PERFUMES.find((p) => p.id === state.selectedProductId);
      if (product) renderInfoTab(product);
    });
  });

  if (detailQtyMinus) {
    detailQtyMinus.addEventListener('click', () => {
      if (state.detailQty > 1) {
        state.detailQty--;
        detailQtyVal.textContent = String(state.detailQty);
      }
    });
  }

  if (detailQtyPlus) {
    detailQtyPlus.addEventListener('click', () => {
      state.detailQty++;
      detailQtyVal.textContent = String(state.detailQty);
    });
  }

  if (detailAddToCartBtn) {
    detailAddToCartBtn.addEventListener('click', () => {
      addToCart(state.selectedProductId, state.selectedVolumeIndex, state.detailQty);
    });
  }
}

/* ==========================================================================
   5. NGĂN GIỎ HÀNG VÀ THÔNG BÁO NHANH (DÙNG CHUNG MỌI TRANG)
   ========================================================================== */
function saveCart() {
  localStorage.setItem('maison_aura_cart', JSON.stringify(state.cart));
}

function addToCart(productId, volIndex = 1, qty = 1) {
  if (!currentUser) {
    showToast('Vui lòng đăng nhập để thêm sản phẩm vào giỏ hàng.');
    openAuthModal('login');
    return;
  }

  const product = PERFUMES.find((p) => p.id === productId);
  if (!product) return;
  const vol = product.volumes[volIndex] || product.volumes[1];

  const existing = state.cart.find((item) => item.id === productId && item.ml === vol.ml);
  if (existing) {
    existing.qty += qty;
  } else {
    state.cart.push({
      id: product.id,
      name: product.name,
      image: product.image,
      ml: vol.ml,
      price: vol.price,
      qty
    });
  }

  saveCart();
  renderCart();

  if (cartCount) {
    cartCount.classList.remove('is-bumping');
    void cartCount.offsetWidth;
    cartCount.classList.add('is-bumping');
  }

  showToast(`Đã thêm ${product.name} (${vol.ml}ml) vào giỏ hàng`);
}

function renderCart() {
  if (!cartCount || !cartItemsList) return;
  const totalQty = state.cart.reduce((sum, item) => sum + item.qty, 0);
  cartCount.textContent = String(totalQty);
  cartItemLabel.textContent = `${totalQty} sản phẩm`;

  const itemsTotal = state.cart.reduce((sum, item) => sum + item.price * item.qty, 0);
  const giftCost = state.giftWrap && totalQty > 0 ? 50000 : 0;
  const finalTotal = itemsTotal + giftCost;
  cartSubtotal.textContent = formatVND(finalTotal);

  const freeShipGoal = 1500000;
  const progress = Math.min(100, (itemsTotal / freeShipGoal) * 100);
  freeShipBar.style.width = `${progress}%`;
  if (itemsTotal >= freeShipGoal) {
    freeShipText.innerHTML = '✦ Bạn đã được <strong>Miễn phí vận chuyển toàn quốc</strong>';
  } else {
    freeShipText.innerHTML = `Mua thêm <strong>${formatVND(freeShipGoal - itemsTotal)}</strong> để được miễn phí vận chuyển`;
  }

  if (state.cart.length === 0) {
    cartItemsList.innerHTML = `
      <div class="cart-empty">
        <p style="font-family: var(--font-serif); font-size: 1.4rem; color: var(--text-dark); margin-bottom: 6px;">Giỏ hàng đang trống</p>
        <p style="font-size: 0.85rem;">Hãy chọn một mùi hương chữ ký để bắt đầu hành trình khứu giác của bạn.</p>
      </div>
    `;
    return;
  }

  cartItemsList.innerHTML = state.cart
    .map(
      (item, idx) => `
        <div class="cart-item">
          <img src="${item.image}" alt="${item.name}" />
          <div class="cart-item-info">
            <div>
              <div class="cart-item-top">
                <h4>${item.name}</h4>
                <button type="button" class="cart-remove-btn" data-remove="${idx}">Xóa</button>
              </div>
              <span class="cart-item-meta">Dung tích ${item.ml}ml • Kèm 2 mẫu thử 2ml</span>
            </div>
            <div class="cart-item-bottom">
              <div class="mini-qty">
                <button type="button" data-dec="${idx}">−</button>
                <span>${item.qty}</span>
                <button type="button" data-inc="${idx}">+</button>
              </div>
              <strong>${formatVND(item.price * item.qty)}</strong>
            </div>
          </div>
        </div>
      `
    )
    .join('');

  cartItemsList.querySelectorAll('[data-remove]').forEach((btn) => {
    btn.addEventListener('click', () => {
      state.cart.splice(Number(btn.dataset.remove), 1);
      saveCart();
      renderCart();
    });
  });

  cartItemsList.querySelectorAll('[data-dec]').forEach((btn) => {
    btn.addEventListener('click', () => {
      const idx = Number(btn.dataset.dec);
      if (state.cart[idx].qty > 1) {
        state.cart[idx].qty--;
      } else {
        state.cart.splice(idx, 1);
      }
      saveCart();
      renderCart();
    });
  });

  cartItemsList.querySelectorAll('[data-inc]').forEach((btn) => {
    btn.addEventListener('click', () => {
      state.cart[Number(btn.dataset.inc)].qty++;
      saveCart();
      renderCart();
    });
  });
}

function openCart() {
  if (!cartDrawer || !cartBackdrop) return;
  cartDrawer.classList.add('is-open');
  cartBackdrop.classList.add('is-open');
  cartDrawer.setAttribute('aria-hidden', 'false');
}

function closeCart() {
  if (!cartDrawer || !cartBackdrop) return;
  cartDrawer.classList.remove('is-open');
  cartBackdrop.classList.remove('is-open');
  cartDrawer.setAttribute('aria-hidden', 'true');
}

if (cartOpenBtn) cartOpenBtn.addEventListener('click', openCart);
if (cartCloseBtn) cartCloseBtn.addEventListener('click', closeCart);
if (cartBackdrop) cartBackdrop.addEventListener('click', closeCart);

if (giftWrapCheck) {
  giftWrapCheck.addEventListener('change', (e) => {
    state.giftWrap = e.target.checked;
    renderCart();
  });
}

if (checkoutBtn) {
  checkoutBtn.addEventListener('click', () => {
    if (state.cart.length === 0) {
      showToast('Vui lòng thêm ít nhất 1 sản phẩm vào giỏ hàng');
      return;
    }
    closeCart();
    openCheckoutModal();
  });
}

/* Mở và đóng menu trên điện thoại */
if (mobileMenuBtn && mobileNav) {
  mobileMenuBtn.addEventListener('click', () => {
    const open = mobileNav.classList.toggle('is-open');
    mobileNav.setAttribute('aria-hidden', String(!open));
  });

  mobileNav.querySelectorAll('a').forEach((link) => {
    link.addEventListener('click', () => {
      mobileNav.classList.remove('is-open');
      mobileNav.setAttribute('aria-hidden', 'true');
    });
  });
}

/* Xử lý đăng ký nhận bản tin */
if (newsletterForm) {
  newsletterForm.addEventListener('submit', (e) => {
    e.preventDefault();
    const emailInput = document.getElementById('newsletterEmail');
    if (emailInput && emailInput.value.trim()) {
      showToast('Cảm ơn bạn! Mã ưu đãi AURA10 đã được gửi tới email.');
      emailInput.value = '';
    }
  });
}

function showToast(message) {
  if (!toastContainer) return;
  const el = document.createElement('div');
  el.className = 'toast';
  el.textContent = message;
  toastContainer.appendChild(el);
  setTimeout(() => {
    el.style.opacity = '0';
    el.style.transform = 'translateY(10px)';
    el.style.transition = 'all 0.3s ease';
    setTimeout(() => el.remove(), 300);
  }, 3200);
}
