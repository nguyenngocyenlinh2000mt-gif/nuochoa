/* ==========================================================================
   7. ADMIN ATELIER DASHBOARD (CRUD PRODUCTS, ORDERS, USERS, ANALYTICS)
   ========================================================================== */
const adminAccessGate = document.getElementById('adminAccessGate');
const gateOpenLoginBtn = document.getElementById('gateOpenLoginBtn');
const adminOverlay = document.getElementById('adminOverlay');
const adminNavBtns = Array.from(document.querySelectorAll('.admin-nav-btn'));
const adminViewTitle = document.getElementById('adminViewTitle');
const adminViewSub = document.getElementById('adminViewSub');
const adminNewProductBtn = document.getElementById('adminNewProductBtn');

const adminPanelOverview = document.getElementById('adminPanelOverview');
const adminPanelProducts = document.getElementById('adminPanelProducts');
const adminPanelOrders = document.getElementById('adminPanelOrders');
const adminPanelUsers = document.getElementById('adminPanelUsers');

const adminKpiGrid = document.getElementById('adminKpiGrid');
const adminFamilyChart = document.getElementById('adminFamilyChart');
const adminRecentOrders = document.getElementById('adminRecentOrders');
const adminProductSearch = document.getElementById('adminProductSearch');
const adminProductCount = document.getElementById('adminProductCount');
const adminProductsTbody = document.getElementById('adminProductsTbody');
const adminOrdersTbody = document.getElementById('adminOrdersTbody');
const adminUsersTbody = document.getElementById('adminUsersTbody');

const adminProdModalBackdrop = document.getElementById('adminProdModalBackdrop');
const adminProdModalClose = document.getElementById('adminProdModalClose');
const adminProdModalTitle = document.getElementById('adminProdModalTitle');
const adminProductForm = document.getElementById('adminProductForm');
const apImageUpload = document.getElementById('apImageUpload');

let uploadedImageDataUrl = '';

function initAdminPage() {
  if (!adminOverlay || !adminAccessGate) return;
  const isAdmin = Boolean(currentUser && currentUser.role === 'admin');
  adminAccessGate.classList.toggle('is-hidden', isAdmin);
  adminOverlay.classList.toggle('is-hidden', !isAdmin);
  if (isAdmin) {
    renderAdminAll();
  }
}

if (gateOpenLoginBtn) {
  gateOpenLoginBtn.addEventListener('click', () => openAuthModal('login'));
}

const ADMIN_TAB_TITLES = {
  overview: ['Tổng Quan Cửa Hàng', 'Theo dõi doanh thu, sản phẩm nước hoa và đơn hàng theo thời gian thực.'],
  products: ['Quản Lý Sản Phẩm', 'Thêm mới, chỉnh sửa tầng hương, giá bán hoặc xóa sản phẩm khỏi cửa hàng.'],
  orders: ['Quản Lý Đơn Hàng', 'Cập nhật trạng thái xử lý và giao nhận cho từng đơn đặt hàng.'],
  users: ['Tài Khoản & Khách Hàng', 'Quản lý danh sách thành viên đăng ký và phân quyền quản trị.']
};

adminNavBtns.forEach((btn) => {
  btn.addEventListener('click', () => {
    const tab = btn.dataset.adminTab;
    adminNavBtns.forEach((b) => b.classList.toggle('is-active', b === btn));

    adminPanelOverview.classList.toggle('is-hidden', tab !== 'overview');
    adminPanelProducts.classList.toggle('is-hidden', tab !== 'products');
    adminPanelOrders.classList.toggle('is-hidden', tab !== 'orders');
    adminPanelUsers.classList.toggle('is-hidden', tab !== 'users');

    const [title, sub] = ADMIN_TAB_TITLES[tab];
    adminViewTitle.textContent = title;
    adminViewSub.textContent = sub;
    renderAdminAll();
  });
});

function syncStorefrontFromAdmin() {
  savePerfumes();
  if (filterPills) {
    const allPill = filterPills.querySelector('[data-filter="all"]');
    if (allPill) allPill.textContent = `Tất cả (${PERFUMES.length})`;
  }
  if (productGrid) renderProducts();
  if (homeFeaturedGrid) renderHomeFeatured();
  if (detailShowcase && PERFUMES.length > 0) {
    const active = PERFUMES.find((p) => p.id === state.selectedProductId) || PERFUMES[0];
    updateDetailDOM(active);
  }
}

function renderAdminAll() {
  ordersList = loadOrders();
  usersList = loadUsers();

  // KPIs
  const totalRevenue = ordersList
    .filter((o) => o.status !== 'cancelled')
    .reduce((sum, o) => sum + o.total, 0);

  adminKpiGrid.innerHTML = `
    <div class="kpi-card">
      <span>Tổng doanh thu</span>
      <strong>${formatVND(totalRevenue)}</strong>
      <small>▲ Tính từ ${ordersList.length} đơn hàng</small>
    </div>
    <div class="kpi-card">
      <span>Đơn hàng</span>
      <strong>${ordersList.length}</strong>
      <small>${ordersList.filter((o) => o.status === 'pending').length} đơn chờ xác nhận</small>
    </div>
    <div class="kpi-card">
      <span>Sản phẩm nước hoa</span>
      <strong>${PERFUMES.length}</strong>
      <small>Đang hiển thị trên storefront</small>
    </div>
    <div class="kpi-card">
      <span>Khách hàng &amp; Admin</span>
      <strong>${usersList.length}</strong>
      <small>Tài khoản đã đăng ký</small>
    </div>
  `;

  // Family Chart
  const families = ['woody', 'floral', 'citrus', 'amber'];
  const maxCount = Math.max(1, ...families.map((f) => PERFUMES.filter((p) => p.family === f).length));
  adminFamilyChart.innerHTML = families
    .map((f) => {
      const count = PERFUMES.filter((p) => p.family === f).length;
      const pct = Math.round((count / maxCount) * 100);
      return `
        <div class="chart-row">
          <div class="chart-row-head">
            <span>${FAMILY_LABELS[f]}</span>
            <strong>${count} chai</strong>
          </div>
          <div class="chart-track"><div class="chart-fill" style="width: ${pct}%"></div></div>
        </div>
      `;
    })
    .join('');

  // Recent Orders
  adminRecentOrders.innerHTML = ordersList.slice(0, 4).map((o) => {
    const st = ORDER_STATUS_META[o.status] || ORDER_STATUS_META.pending;
    return `
      <div class="order-mini-card">
        <div class="order-mini-top">
          <span>#${o.id} • ${o.customerName}</span>
          <span class="status-pill ${st.cls}">${st.label}</span>
        </div>
        <div style="color: var(--text-muted);">${o.items.map((i) => `${i.name} (${i.ml}ml)`).join(', ')}</div>
        <strong>${formatVND(o.total)}</strong>
      </div>
    `;
  }).join('') || '<p style="color:var(--text-muted)">Chưa có đơn hàng nào.</p>';

  // Products Table
  const q = (adminProductSearch.value || '').trim().toLowerCase();
  const filteredProds = PERFUMES.filter(
    (p) => p.name.toLowerCase().includes(q) || p.familyLabel.toLowerCase().includes(q)
  );
  adminProductCount.textContent = `${filteredProds.length} sản phẩm`;

  adminProductsTbody.innerHTML = filteredProds
    .map(
      (p) => `
        <tr>
          <td>
            <div class="tbl-prod-cell">
              <img src="${p.image}" alt="${p.name}" />
              <div>
                <strong>${p.name}</strong>
                <div style="font-size:0.74rem; color:var(--text-muted);">${p.badge}</div>
              </div>
            </div>
          </td>
          <td>${p.familyLabel}</td>
          <td>${p.concentration}</td>
          <td><strong>${formatVND(p.volumes[1].price)}</strong></td>
          <td>${p.longevityLabel}</td>
          <td>
            <div class="tbl-actions">
              <button type="button" class="btn-xs" data-edit-prod="${p.id}">Sửa</button>
              <button type="button" class="btn-xs danger" data-del-prod="${p.id}">Xóa</button>
            </div>
          </td>
        </tr>
      `
    )
    .join('');

  adminProductsTbody.querySelectorAll('[data-edit-prod]').forEach((btn) => {
    btn.addEventListener('click', () => openAdminProductModal(btn.dataset.editProd));
  });

  adminProductsTbody.querySelectorAll('[data-del-prod]').forEach((btn) => {
    btn.addEventListener('click', () => {
      if (PERFUMES.length <= 1) {
        showToast('Cần giữ lại ít nhất 1 sản phẩm trên cửa hàng.');
        return;
      }
      const target = PERFUMES.find((p) => p.id === btn.dataset.delProd);
      PERFUMES = PERFUMES.filter((p) => p.id !== btn.dataset.delProd);
      syncStorefrontFromAdmin();
      renderAdminAll();
      showToast(`Đã xóa sản phẩm "${target ? target.name : ''}"`);
    });
  });

  // Orders Table
  adminOrdersTbody.innerHTML = ordersList
    .map(
      (o) => `
        <tr>
          <td><strong>#${o.id}</strong><br><small style="color:var(--text-muted)">${o.createdAt}</small></td>
          <td>
            <strong>${o.customerName}</strong><br>
            <small style="color:var(--text-muted)">${o.customerPhone} • ${o.address}</small>
          </td>
          <td>${o.items.map((i) => `${i.name} (${i.ml}ml) ×${i.qty}`).join('<br>')}</td>
          <td><strong>${formatVND(o.total)}</strong></td>
          <td>
            <select class="order-status-select" data-order-id="${o.id}">
              ${Object.entries(ORDER_STATUS_META)
                .map(([key, meta]) => `<option value="${key}" ${o.status === key ? 'selected' : ''}>${meta.label}</option>`)
                .join('')}
            </select>
          </td>
        </tr>
      `
    )
    .join('');

  adminOrdersTbody.querySelectorAll('.order-status-select').forEach((sel) => {
    sel.addEventListener('change', (e) => {
      const target = ordersList.find((o) => o.id === sel.dataset.orderId);
      if (target) {
        target.status = e.target.value;
        saveOrders(ordersList);
        renderAdminAll();
        showToast(`Đã cập nhật trạng thái đơn #${target.id}`);
      }
    });
  });

  // Users Table
  adminUsersTbody.innerHTML = usersList
    .map(
      (u) => `
        <tr>
          <td><strong>${u.name}</strong></td>
          <td>${u.email}</td>
          <td>${u.phone || '—'}</td>
          <td>
            <span class="status-pill ${u.role === 'admin' ? 'status-shipping' : 'status-completed'}">
              ${u.role === 'admin' ? 'Admin' : 'Khách hàng'}
            </span>
          </td>
          <td>
            <div class="tbl-actions">
              <button type="button" class="btn-xs" data-toggle-role="${u.id}">
                ${u.role === 'admin' ? 'Hạ xuống Khách' : 'Cấp quyền Admin'}
              </button>
              <button type="button" class="btn-xs danger" data-del-user="${u.id}">Xóa</button>
            </div>
          </td>
        </tr>
      `
    )
    .join('');

  adminUsersTbody.querySelectorAll('[data-toggle-role]').forEach((btn) => {
    btn.addEventListener('click', () => {
      const target = usersList.find((u) => u.id === btn.dataset.toggleRole);
      if (!target) return;
      if (currentUser && target.id === currentUser.id) {
        showToast('Không thể tự thay đổi quyền của chính bạn.');
        return;
      }
      target.role = target.role === 'admin' ? 'customer' : 'admin';
      saveUsers(usersList);
      renderAdminAll();
      showToast(`Đã cập nhật vai trò cho ${target.name}`);
    });
  });

  adminUsersTbody.querySelectorAll('[data-del-user]').forEach((btn) => {
    btn.addEventListener('click', () => {
      if (currentUser && btn.dataset.delUser === currentUser.id) {
        showToast('Không thể xóa tài khoản Admin đang đăng nhập.');
        return;
      }
      usersList = usersList.filter((u) => u.id !== btn.dataset.delUser);
      saveUsers(usersList);
      renderAdminAll();
      showToast('Đã xóa tài khoản khỏi hệ thống.');
    });
  });
}

if (adminProductSearch) adminProductSearch.addEventListener('input', renderAdminAll);

/* Admin Product Add / Edit Modal */
function openAdminProductModal(productId = null) {
  uploadedImageDataUrl = '';
  apImageUpload.value = '';

  if (productId) {
    const p = PERFUMES.find((item) => item.id === productId);
    if (!p) return;
    adminProdModalTitle.textContent = `Chỉnh Sửa: ${p.name}`;
    document.getElementById('apId').value = p.id;
    document.getElementById('apName').value = p.name;
    document.getElementById('apFamily').value = p.family;
    document.getElementById('apSubtitle').value = p.subtitle;
    document.getElementById('apConc').value = p.concentration;
    document.getElementById('apBadge').value = p.badge;
    document.getElementById('apLongevity').value = p.longevityLabel;
    document.getElementById('apPrice30').value = p.volumes[0].price;
    document.getElementById('apPrice50').value = p.volumes[1].price;
    document.getElementById('apPrice100').value = p.volumes[2].price;
    const selectEl = document.getElementById('apImageSelect');
    if (Array.from(selectEl.options).some((o) => o.value === p.image)) {
      selectEl.value = p.image;
    }
    document.getElementById('apTopNotes').value = p.pyramid.top.notes.join(', ');
    document.getElementById('apHeartNotes').value = p.pyramid.heart.notes.join(', ');
    document.getElementById('apBaseNotes').value = p.pyramid.base.notes.join(', ');
    document.getElementById('apStory').value = p.story || '';
  } else {
    adminProdModalTitle.textContent = 'Thêm Nước Hoa Mới';
    adminProductForm.reset();
    document.getElementById('apId').value = '';
    document.getElementById('apConc').value = 'Extrait de Parfum • 25%';
    document.getElementById('apBadge').value = 'Mới ra mắt';
    document.getElementById('apLongevity').value = '10–12 giờ';
    document.getElementById('apPrice30').value = 2100000;
    document.getElementById('apPrice50').value = 3200000;
    document.getElementById('apPrice100').value = 4500000;
  }

  adminProdModalBackdrop.classList.add('is-open');
  adminProdModalBackdrop.setAttribute('aria-hidden', 'false');
}

function closeAdminProductModal() {
  adminProdModalBackdrop.classList.remove('is-open');
  adminProdModalBackdrop.setAttribute('aria-hidden', 'true');
}

if (adminNewProductBtn) adminNewProductBtn.addEventListener('click', () => openAdminProductModal(null));
if (adminProdModalClose) adminProdModalClose.addEventListener('click', closeAdminProductModal);
if (adminProdModalBackdrop) {
  adminProdModalBackdrop.addEventListener('click', (e) => {
    if (e.target === adminProdModalBackdrop) closeAdminProductModal();
  });
}

if (apImageUpload) {
  apImageUpload.addEventListener('change', (e) => {
    const file = e.target.files[0];
    if (!file) return;
    const reader = new FileReader();
    reader.onload = () => {
      uploadedImageDataUrl = reader.result;
      showToast('Đã tải ảnh mới lên sẵn sàng lưu!');
    };
    reader.readAsDataURL(file);
  });
}

if (adminProductForm) adminProductForm.addEventListener('submit', (e) => {
  e.preventDefault();
  const editId = document.getElementById('apId').value;
  const name = document.getElementById('apName').value.trim();
  const family = document.getElementById('apFamily').value;
  const subtitle = document.getElementById('apSubtitle').value.trim();
  const concentration = document.getElementById('apConc').value.trim();
  const badge = document.getElementById('apBadge').value.trim();
  const longevityLabel = document.getElementById('apLongevity').value.trim();
  const p30 = Number(document.getElementById('apPrice30').value);
  const p50 = Number(document.getElementById('apPrice50').value);
  const p100 = Number(document.getElementById('apPrice100').value);
  const chosenImage = uploadedImageDataUrl || document.getElementById('apImageSelect').value;

  const parseNotes = (val) =>
    val.split(',').map((s) => s.trim()).filter(Boolean);

  const topNotes = parseNotes(document.getElementById('apTopNotes').value);
  const heartNotes = parseNotes(document.getElementById('apHeartNotes').value);
  const baseNotes = parseNotes(document.getElementById('apBaseNotes').value);
  const story = document.getElementById('apStory').value.trim() || subtitle;

  const summary = [topNotes[0], heartNotes[0], baseNotes[0]].filter(Boolean).join(' • ');

  if (editId) {
    const idx = PERFUMES.findIndex((p) => p.id === editId);
    if (idx !== -1) {
      PERFUMES[idx] = {
        ...PERFUMES[idx],
        name,
        subtitle,
        family,
        familyLabel: FAMILY_LABELS[family],
        concentration,
        badge,
        longevityLabel,
        image: chosenImage,
        gallery: [
          { src: chosenImage, caption: 'Chai Chính' },
          ...PERFUMES[idx].gallery.slice(1)
        ],
        volumes: [
          { ml: 30, price: p30 },
          { ml: 50, price: p50 },
          { ml: 100, price: p100 }
        ],
        notesSummary: summary,
        pyramid: {
          top: { time: '0 – 30 phút', notes: topNotes },
          heart: { time: '30 phút – 4 giờ', notes: heartNotes },
          base: { time: '4 – 14 giờ', notes: baseNotes }
        },
        story
      };
      showToast(`Đã cập nhật "${name}" và đồng bộ cửa hàng!`);
    }
  } else {
    const newId = name.toLowerCase().replace(/[^a-z0-9]+/g, '-') + '-' + Date.now().toString().slice(-4);
    const newProd = {
      id: newId,
      name,
      subtitle,
      family,
      familyLabel: FAMILY_LABELS[family],
      concentration,
      badge,
      rating: '5.0',
      reviews: 1,
      longevityScore: 90,
      longevityLabel,
      sillageScore: 84,
      sillageLabel: 'Tỏa hương cân bằng',
      image: chosenImage,
      gallery: [
        { src: chosenImage, caption: 'Chai Studio' },
        { src: 'assets/hero-1.jpg', caption: 'Chiến dịch' },
        { src: 'assets/hero-3.jpg', caption: 'Atelier' }
      ],
      volumes: [
        { ml: 30, price: p30 },
        { ml: 50, price: p50 },
        { ml: 100, price: p100 }
      ],
      notesSummary: summary,
      pyramid: {
        top: { time: '0 – 30 phút', notes: topNotes },
        heart: { time: '30 phút – 4 giờ', notes: heartNotes },
        base: { time: '4 – 14 giờ', notes: baseNotes }
      },
      story,
      specs: {
        origin: 'Grasse, Pháp',
        gender: 'Unisex',
        season: 'Quanh năm',
        aging: 'Ủ lạnh 90 ngày',
        ingredients: 'Alcohol Denat (hữu cơ), Tinh dầu thiên nhiên nguyên bản.'
      },
      care: 'Xịt ở khoảng cách 15cm lên vùng mạch đập. Bảo quản nơi khô mát tránh ánh nắng.'
    };
    PERFUMES.unshift(newProd);
    state.selectedProductId = newId;
    showToast(`Đã thêm mới "${name}" lên cửa hàng!`);
  }

  closeAdminProductModal();
  syncStorefrontFromAdmin();
  renderAdminAll();
});

