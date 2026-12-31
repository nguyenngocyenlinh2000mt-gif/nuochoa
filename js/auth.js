/* ==========================================================================
   6. STORAGE SEEDING, AUTHENTICATION (LOGIN / REGISTER) & PROFILE
   ========================================================================== */
const STORAGE_KEYS = {
  products: 'maison_aura_products_v2',
  users: 'maison_aura_users_v1',
  orders: 'maison_aura_orders_v1',
  session: 'maison_aura_session_v1'
};

const FAMILY_LABELS = {
  woody: 'Gỗ & Trầm Phương Đông',
  floral: 'Hoa Cỏ Quyến Rũ',
  citrus: 'Cam Chanh Tươi Mát',
  amber: 'Hổ Phách Phương Đông'
};

const ORDER_STATUS_META = {
  pending: { label: 'Chờ xác nhận', cls: 'status-pending' },
  packing: { label: 'Đang đóng gói', cls: 'status-packing' },
  shipping: { label: 'Đang giao hàng', cls: 'status-shipping' },
  completed: { label: 'Hoàn thành', cls: 'status-completed' },
  cancelled: { label: 'Đã hủy', cls: 'status-cancelled' }
};

function loadPerfumes() {
  try {
    const saved = JSON.parse(localStorage.getItem(STORAGE_KEYS.products));
    if (Array.isArray(saved) && saved.length > 0) return saved;
  } catch (_) {}
  localStorage.setItem(STORAGE_KEYS.products, JSON.stringify(DEFAULT_PERFUMES));
  return JSON.parse(JSON.stringify(DEFAULT_PERFUMES));
}

let PERFUMES = loadPerfumes();

function savePerfumes() {
  localStorage.setItem(STORAGE_KEYS.products, JSON.stringify(PERFUMES));
}

function loadUsers() {
  try {
    const saved = JSON.parse(localStorage.getItem(STORAGE_KEYS.users));
    if (Array.isArray(saved) && saved.length > 0) return saved;
  } catch (_) {}
  const seedUsers = [
    {
      id: 'u-admin',
      name: 'Quản trị viên Maison',
      email: 'admin@maisonaura.vn',
      phone: '0909 888 666',
      password: 'admin123',
      role: 'admin'
    },
    {
      id: 'u-guest',
      name: 'Nguyễn Minh Anh',
      email: 'khach@maisonaura.vn',
      phone: '0912 345 678',
      password: 'khach123',
      role: 'customer'
    }
  ];
  localStorage.setItem(STORAGE_KEYS.users, JSON.stringify(seedUsers));
  return seedUsers;
}

function saveUsers(users) {
  localStorage.setItem(STORAGE_KEYS.users, JSON.stringify(users));
}

function loadOrders() {
  try {
    const saved = JSON.parse(localStorage.getItem(STORAGE_KEYS.orders));
    if (Array.isArray(saved)) return saved;
  } catch (_) {}
  const seedOrders = [
    {
      id: 'MA-2601',
      customerName: 'Nguyễn Minh Anh',
      customerEmail: 'khach@maisonaura.vn',
      customerPhone: '0912 345 678',
      address: '45 Lê Lợi, Quận 1, TP.HCM',
      payment: 'COD',
      items: [{ name: 'Midnight Oud', ml: 50, qty: 1, price: 3450000 }],
      giftWrap: true,
      total: 3500000,
      status: 'completed',
      createdAt: '02/12/2026 14:20'
    },
    {
      id: 'MA-2602',
      customerName: 'Trần Hoàng Long',
      customerEmail: 'long.tran@gmail.com',
      customerPhone: '0988 112 233',
      address: '12 Tràng Tiền, Hoàn Kiếm, Hà Nội',
      payment: 'QR',
      items: [{ name: 'Ambre Doré', ml: 100, qty: 1, price: 4990000 }],
      giftWrap: false,
      total: 4990000,
      status: 'shipping',
      createdAt: '03/12/2026 09:45'
    }
  ];
  localStorage.setItem(STORAGE_KEYS.orders, JSON.stringify(seedOrders));
  return seedOrders;
}

function saveOrders(orders) {
  localStorage.setItem(STORAGE_KEYS.orders, JSON.stringify(orders));
}

let usersList = loadUsers();
let ordersList = loadOrders();
let currentUser = JSON.parse(localStorage.getItem(STORAGE_KEYS.session) || 'null');

/* Auth & Profile DOM */
const openAuthBtn = document.getElementById('openAuthBtn');
const footerAuthLink = document.getElementById('footerAuthLink');
const userMenuWrap = document.getElementById('userMenuWrap');
const userMenuBtn = document.getElementById('userMenuBtn');
const userDropdown = document.getElementById('userDropdown');
const userAvatar = document.getElementById('userAvatar');
const userNameShort = document.getElementById('userNameShort');
const userRoleBadge = document.getElementById('userRoleBadge');
const dropdownUserName = document.getElementById('dropdownUserName');
const dropdownUserEmail = document.getElementById('dropdownUserEmail');
const openProfileBtn = document.getElementById('openProfileBtn');
const openAdminBtn = document.getElementById('openAdminBtn');
const logoutBtn = document.getElementById('logoutBtn');

const authBackdrop = document.getElementById('authBackdrop');
const authCloseBtn = document.getElementById('authCloseBtn');
const authTabs = Array.from(document.querySelectorAll('.auth-tab'));
const loginForm = document.getElementById('loginForm');
const registerForm = document.getElementById('registerForm');
const loginError = document.getElementById('loginError');
const registerError = document.getElementById('registerError');
const fillAdminDemoBtn = document.getElementById('fillAdminDemoBtn');
const fillUserDemoBtn = document.getElementById('fillUserDemoBtn');

const profileBackdrop = document.getElementById('profileBackdrop');
const profileCloseBtn = document.getElementById('profileCloseBtn');
const profileAvatarLg = document.getElementById('profileAvatarLg');
const profileRoleLabel = document.getElementById('profileRoleLabel');
const profileName = document.getElementById('profileName');
const profileContact = document.getElementById('profileContact');
const profileOrdersList = document.getElementById('profileOrdersList');

const checkoutBackdrop = document.getElementById('checkoutBackdrop');
const checkoutCloseBtn = document.getElementById('checkoutCloseBtn');
const checkoutForm = document.getElementById('checkoutForm');
const checkoutSummaryBox = document.getElementById('checkoutSummaryBox');

function getInitials(name) {
  const parts = (name || 'MA').trim().split(/\s+/);
  return parts.length >= 2
    ? (parts[0][0] + parts[parts.length - 1][0]).toUpperCase()
    : parts[0].slice(0, 2).toUpperCase();
}

function updateAuthUI() {
  if (!currentUser) {
    openAuthBtn.classList.remove('is-hidden');
    userMenuWrap.classList.add('is-hidden');
    userDropdown.classList.remove('is-open');
    return;
  }

  openAuthBtn.classList.add('is-hidden');
  userMenuWrap.classList.remove('is-hidden');

  const initials = getInitials(currentUser.name);
  userAvatar.textContent = initials;
  const shortName = currentUser.name.split(/\s+/).slice(-1)[0];
  userNameShort.textContent = shortName;
  dropdownUserName.textContent = currentUser.name;
  dropdownUserEmail.textContent = currentUser.email;

  const isAdmin = currentUser.role === 'admin';
  userRoleBadge.classList.toggle('is-hidden', !isAdmin);
  openAdminBtn.classList.toggle('is-hidden', !isAdmin);
}

function openAuthModal(defaultTab = 'login') {
  switchAuthTab(defaultTab);
  loginError.classList.add('is-hidden');
  registerError.classList.add('is-hidden');
  authBackdrop.classList.add('is-open');
  authBackdrop.setAttribute('aria-hidden', 'false');
}

function closeAuthModal() {
  authBackdrop.classList.remove('is-open');
  authBackdrop.setAttribute('aria-hidden', 'true');
}

function switchAuthTab(tabName) {
  authTabs.forEach((btn) => btn.classList.toggle('is-active', btn.dataset.authTab === tabName));
  loginForm.classList.toggle('is-hidden', tabName !== 'login');
  registerForm.classList.toggle('is-hidden', tabName !== 'register');
}

if (openAuthBtn) openAuthBtn.addEventListener('click', () => openAuthModal('login'));
if (footerAuthLink) {
  footerAuthLink.addEventListener('click', () => {
    if (currentUser && currentUser.role === 'admin') {
      window.location.href = 'quan-tri.html';
    } else {
      openAuthModal('login');
    }
  });
}
authCloseBtn.addEventListener('click', closeAuthModal);
authBackdrop.addEventListener('click', (e) => {
  if (e.target === authBackdrop) closeAuthModal();
});

authTabs.forEach((btn) => {
  btn.addEventListener('click', () => switchAuthTab(btn.dataset.authTab));
});

document.querySelectorAll('.toggle-pw').forEach((btn) => {
  btn.addEventListener('click', () => {
    const input = document.getElementById(btn.dataset.target);
    if (!input) return;
    input.type = input.type === 'password' ? 'text' : 'password';
  });
});

fillAdminDemoBtn.addEventListener('click', () => {
  document.getElementById('loginEmail').value = 'admin@maisonaura.vn';
  document.getElementById('loginPassword').value = 'admin123';
  loginError.classList.add('is-hidden');
});

fillUserDemoBtn.addEventListener('click', () => {
  document.getElementById('loginEmail').value = 'khach@maisonaura.vn';
  document.getElementById('loginPassword').value = 'khach123';
  loginError.classList.add('is-hidden');
});

loginForm.addEventListener('submit', (e) => {
  e.preventDefault();
  const email = document.getElementById('loginEmail').value.trim().toLowerCase();
  const password = document.getElementById('loginPassword').value;

  usersList = loadUsers();
  const found = usersList.find((u) => u.email.toLowerCase() === email && u.password === password);
  if (!found) {
    loginError.textContent = 'Email hoặc mật khẩu không chính xác. Vui lòng thử lại.';
    loginError.classList.remove('is-hidden');
    return;
  }

  currentUser = { id: found.id, name: found.name, email: found.email, phone: found.phone, role: found.role };
  localStorage.setItem(STORAGE_KEYS.session, JSON.stringify(currentUser));
  updateAuthUI();
  closeAuthModal();
  showToast(`Chào mừng ${found.name} quay trở lại!`);

  if (found.role === 'admin') {
    if (document.body.dataset.page === 'admin' && typeof initAdminPage === 'function') {
      initAdminPage();
    } else {
      setTimeout(() => {
        window.location.href = 'quan-tri.html';
      }, 320);
    }
  } else if (document.body.dataset.page === 'admin' && typeof initAdminPage === 'function') {
    initAdminPage();
  }
});

registerForm.addEventListener('submit', (e) => {
  e.preventDefault();
  const name = document.getElementById('regName').value.trim();
  const email = document.getElementById('regEmail').value.trim().toLowerCase();
  const phone = document.getElementById('regPhone').value.trim();
  const password = document.getElementById('regPassword').value;
  const confirm = document.getElementById('regConfirm').value;

  if (password.length < 6) {
    registerError.textContent = 'Mật khẩu phải có ít nhất 6 ký tự.';
    registerError.classList.remove('is-hidden');
    return;
  }
  if (password !== confirm) {
    registerError.textContent = 'Mật khẩu xác nhận không khớp.';
    registerError.classList.remove('is-hidden');
    return;
  }

  usersList = loadUsers();
  if (usersList.some((u) => u.email.toLowerCase() === email)) {
    registerError.textContent = 'Email này đã được đăng ký. Vui lòng đăng nhập.';
    registerError.classList.remove('is-hidden');
    return;
  }

  const newUser = {
    id: 'u-' + Date.now(),
    name,
    email,
    phone,
    password,
    role: 'customer'
  };
  usersList.push(newUser);
  saveUsers(usersList);

  currentUser = { id: newUser.id, name: newUser.name, email: newUser.email, phone: newUser.phone, role: newUser.role };
  localStorage.setItem(STORAGE_KEYS.session, JSON.stringify(currentUser));
  updateAuthUI();
  closeAuthModal();
  registerForm.reset();
  showToast(`Đăng ký thành công! Chào mừng ${name} đến với Maison Aura.`);
});

userMenuBtn.addEventListener('click', (e) => {
  e.stopPropagation();
  const open = userDropdown.classList.toggle('is-open');
  userMenuBtn.setAttribute('aria-expanded', String(open));
  userDropdown.setAttribute('aria-hidden', String(!open));
});

document.addEventListener('click', (e) => {
  if (!userMenuWrap.contains(e.target)) {
    userDropdown.classList.remove('is-open');
    userMenuBtn.setAttribute('aria-expanded', 'false');
  }
});

logoutBtn.addEventListener('click', () => {
  currentUser = null;
  localStorage.removeItem(STORAGE_KEYS.session);
  updateAuthUI();
  if (document.body.dataset.page === 'admin' && typeof initAdminPage === 'function') {
    initAdminPage();
  }
  showToast('Bạn đã đăng xuất tài khoản.');
});

/* Profile Modal */
openProfileBtn.addEventListener('click', () => {
  if (!currentUser) return;
  userDropdown.classList.remove('is-open');
  profileAvatarLg.textContent = getInitials(currentUser.name);
  profileRoleLabel.textContent = currentUser.role === 'admin' ? 'QUẢN TRỊ VIÊN' : 'THÀNH VIÊN PRIVÉ';
  profileName.textContent = currentUser.name;
  profileContact.textContent = `${currentUser.email} • ${currentUser.phone || 'Chưa cập nhật SĐT'}`;

  ordersList = loadOrders();
  const myOrders = ordersList.filter((o) => o.customerEmail.toLowerCase() === currentUser.email.toLowerCase());

  if (myOrders.length === 0) {
    profileOrdersList.innerHTML = `<p style="color: var(--text-muted); font-size: 0.85rem;">Bạn chưa có đơn hàng nào.</p>`;
  } else {
    profileOrdersList.innerHTML = myOrders
      .map((o) => {
        const st = ORDER_STATUS_META[o.status] || ORDER_STATUS_META.pending;
        return `
          <div class="order-mini-card">
            <div class="order-mini-top">
              <span>Đơn #${o.id} • ${o.createdAt}</span>
              <span class="status-pill ${st.cls}">${st.label}</span>
            </div>
            <div>${o.items.map((i) => `${i.name} (${i.ml}ml) ×${i.qty}`).join(', ')}</div>
            <div style="color: var(--gold-dark); font-weight: 700;">Tổng: ${formatVND(o.total)}</div>
          </div>
        `;
      })
      .join('');
  }

  profileBackdrop.classList.add('is-open');
  profileBackdrop.setAttribute('aria-hidden', 'false');
});

profileCloseBtn.addEventListener('click', () => {
  profileBackdrop.classList.remove('is-open');
  profileBackdrop.setAttribute('aria-hidden', 'true');
});
profileBackdrop.addEventListener('click', (e) => {
  if (e.target === profileBackdrop) profileCloseBtn.click();
});

/* Checkout Flow */
function openCheckoutModal() {
  const itemsTotal = state.cart.reduce((sum, item) => sum + item.price * item.qty, 0);
  const giftCost = state.giftWrap ? 50000 : 0;
  const total = itemsTotal + giftCost;

  if (currentUser) {
    document.getElementById('chkName').value = currentUser.name || '';
    document.getElementById('chkEmail').value = currentUser.email || '';
    document.getElementById('chkPhone').value = currentUser.phone || '';
  }

  const totalQty = state.cart.reduce((s, i) => s + i.qty, 0);
  checkoutSummaryBox.innerHTML = `
    <span>${totalQty} sản phẩm${state.giftWrap ? ' + Hộp quà lụa' : ''}</span>
    <strong style="font-size: 1.08rem;">${formatVND(total)}</strong>
  `;

  checkoutBackdrop.classList.add('is-open');
  checkoutBackdrop.setAttribute('aria-hidden', 'false');
}

checkoutCloseBtn.addEventListener('click', () => {
  checkoutBackdrop.classList.remove('is-open');
  checkoutBackdrop.setAttribute('aria-hidden', 'true');
});

checkoutForm.addEventListener('submit', (e) => {
  e.preventDefault();
  const itemsTotal = state.cart.reduce((sum, item) => sum + item.price * item.qty, 0);
  const giftCost = state.giftWrap ? 50000 : 0;
  const now = new Date();
  const timeStr = `${String(now.getDate()).padStart(2, '0')}/${String(now.getMonth() + 1).padStart(2, '0')}/${now.getFullYear()} ${String(now.getHours()).padStart(2, '0')}:${String(now.getMinutes()).padStart(2, '0')}`;

  const newOrder = {
    id: 'MA-' + Math.floor(1000 + Math.random() * 9000),
    customerName: document.getElementById('chkName').value.trim(),
    customerPhone: document.getElementById('chkPhone').value.trim(),
    customerEmail: document.getElementById('chkEmail').value.trim().toLowerCase(),
    address: document.getElementById('chkAddress').value.trim(),
    payment: document.getElementById('chkPayment').value,
    items: state.cart.map((i) => ({ name: i.name, ml: i.ml, qty: i.qty, price: i.price })),
    giftWrap: state.giftWrap,
    total: itemsTotal + giftCost,
    status: 'pending',
    createdAt: timeStr
  };

  ordersList = loadOrders();
  ordersList.unshift(newOrder);
  saveOrders(ordersList);

  state.cart = [];
  state.giftWrap = false;
  giftWrapCheck.checked = false;
  saveCart();
  renderCart();

  checkoutBackdrop.classList.remove('is-open');
  checkoutBackdrop.setAttribute('aria-hidden', 'true');
  showToast(`Đặt hàng #${newOrder.id} thành công! Cảm ơn bạn đã chọn Maison Aura.`);
});

