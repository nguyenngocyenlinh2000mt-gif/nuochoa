const cacTepChucNang = [
  'js/perfumes.js',
  'js/storefront.js',
  'js/auth.js',
  'js/admin.js',
  'js/init.js'
];

async function napMucGiaoDien(phanTu) {
  const tenMuc = phanTu.getAttribute('data-giao-dien');
  const phanHoi = await fetch(`cac-muc/${tenMuc}.html`);

  if (!phanHoi.ok) {
    throw new Error(`Không thể tải mục giao diện "${tenMuc}.html" (${phanHoi.status}).`);
  }

  phanTu.innerHTML = await phanHoi.text();
}

function napTepChucNang(duongDan) {
  return new Promise((resolve, reject) => {
    const tep = document.createElement('script');
    tep.src = duongDan;
    tep.onload = resolve;
    tep.onerror = () => reject(new Error(`Không thể tải tập lệnh "${duongDan}".`));
    document.body.appendChild(tep);
  });
}

async function khoiTaoGiaoDien() {
  try {
    const cacPhanTu = Array.from(document.querySelectorAll('[data-giao-dien]'));
    await Promise.all(cacPhanTu.map(napMucGiaoDien));

    for (const tep of cacTepChucNang) {
      await napTepChucNang(tep);
    }
  } catch (error) {
    console.error('Không thể khởi tạo giao diện Maison Aura.', error);
    const thongBaoLoi = document.getElementById('loiTaiTrang');
    if (thongBaoLoi) {
      thongBaoLoi.textContent = 'Không thể tải giao diện. Hãy kiểm tra kết nối máy chủ rồi tải lại trang.';
      thongBaoLoi.classList.remove('is-hidden');
    }
  }
}

khoiTaoGiaoDien();
