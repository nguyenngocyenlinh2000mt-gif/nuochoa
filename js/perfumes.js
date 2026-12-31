/* Default perfume catalog data */
window.MaisonAuraData = window.MaisonAuraData || {};
window.MaisonAuraData.defaultPerfumes = [
  {
    id: 'midnight-oud',
    name: 'Midnight Oud',
    subtitle: 'Vũ điệu trầm mặc của trầm hương cổ thụ và hổ phách hun khói',
    family: 'woody',
    familyLabel: 'Gỗ & Trầm Phương Đông',
    concentration: 'Extrait de Parfum • 28%',
    badge: 'Bán chạy',
    rating: '4.9',
    reviews: 128,
    longevityScore: 94,
    longevityLabel: '12–14 giờ',
    sillageScore: 88,
    sillageLabel: 'Tỏa hương xa (2m)',
    image: 'assets/prod-oud.jpg',
    gallery: [
      { src: 'assets/prod-oud.jpg', caption: 'Chai Studio' },
      { src: 'assets/hero-1.jpg', caption: 'Chiến dịch Ánh Vàng' },
      { src: 'assets/prod-santal.jpg', caption: 'Bộ sưu tập Gỗ' }
    ],
    volumes: [
      { ml: 30, price: 2250000 },
      { ml: 50, price: 3450000 },
      { ml: 100, price: 4850000 }
    ],
    notesSummary: 'Trầm hương • Nghệ tây • Hổ phách',
    pyramid: {
      top: { time: '0 – 30 phút', notes: ['Nghệ Tây Kashmir', 'Cam Bergamot Đen', 'Tiêu Đen Madagascar'] },
      heart: { time: '30 phút – 4 giờ', notes: ['Trầm Hương Lào', 'Hoa Hồng Thổ Nhĩ Kỳ', 'Nhựa Thơm Labdanum'] },
      base: { time: '4 – 14 giờ', notes: ['Hổ Phách Hun Khói', 'Gỗ Đàn Hương Mysore', 'Da Thuộc Mềm'] }
    },
    story: 'Lấy cảm hứng từ những đêm sa mạc tĩnh mịch, Midnight Oud mở đầu bằng vị cay ấm thanh tao của nghệ tây đỏ rồi lắng đọng trên da thành lớp trầm hương sâu thẳm, quyến rũ và đầy uy lực.',
    specs: {
      origin: 'Grasse, Pháp',
      gender: 'Unisex (Thiên Nam tính)',
      season: 'Thu, Đông & Buổi tối',
      aging: 'Ủ lạnh 90 ngày trong bồn gốm',
      ingredients: 'Alcohol Denat (hữu cơ), Tinh dầu thiên nhiên 28%, Nước tinh khiết.'
    },
    care: 'Xịt ở khoảng cách 15cm lên các điểm mạch đập (cổ tay, sau tai, gáy). Không chà xát hai cổ tay vào nhau để tránh phá vỡ cấu trúc tầng hương đầu. Bảo quản nơi thoáng mát, tránh ánh nắng trực tiếp.'
  },
  {
    id: 'rose-velours',
    name: 'Rose Velours',
    subtitle: 'Nhung lụa hoa hồng tháng Năm ướp sương mai và xạ hương trắng',
    family: 'floral',
    familyLabel: 'Hoa Cỏ Quyến Rũ',
    concentration: 'Eau de Parfum • 22%',
    badge: 'Yêu thích',
    rating: '4.9',
    reviews: 96,
    longevityScore: 84,
    longevityLabel: '8–10 giờ',
    sillageScore: 76,
    sillageLabel: 'Tỏa hương vừa (1.5m)',
    image: 'assets/prod-rose.jpg',
    gallery: [
      { src: 'assets/prod-rose.jpg', caption: 'Chai Pha Lê' },
      { src: 'assets/hero-2.jpg', caption: 'Cánh Hồng Nhung' },
      { src: 'assets/prod-nuit.jpg', caption: 'Sắc Đêm Quyến Rũ' }
    ],
    volumes: [
      { ml: 30, price: 1950000 },
      { ml: 50, price: 2950000 },
      { ml: 100, price: 4200000 }
    ],
    notesSummary: 'Hồng Centifolia • Vải thiều • Xạ hương',
    pyramid: {
      top: { time: '0 – 30 phút', notes: ['Vải Thiều Mọng', 'Tiêu Hồng Peru', 'Lê Xanh'] },
      heart: { time: '30 phút – 4 giờ', notes: ['Hoa Hồng Centifolia Grasse', 'Mẫu Đơn Trắng', 'Phong Lữ'] },
      base: { time: '4 – 10 giờ', notes: ['Xạ Hương Trắng', 'Gỗ Tuyết Tùng', 'Hương Cashmere'] }
    },
    story: 'Không phải nét ngọt gắt thông thường, Rose Velours tái hiện khoảnh khắc hàng ngàn đóa hồng Centifolia vừa hé nở lúc 5 giờ sáng — tươi mới, mọng sương nhưng vẫn mềm mại như dải lụa nhung.',
    specs: {
      origin: 'Grasse, Pháp',
      gender: 'Nữ tính / Unisex thanh lịch',
      season: 'Xuân, Thu & Hẹn hò',
      aging: 'Ủ lạnh 75 ngày',
      ingredients: 'Alcohol Denat (hữu cơ), Tinh dầu hoa hồng chưng cất hơi nước 22%.'
    },
    care: 'Có thể xịt nhẹ lên lược chải tóc hoặc lớp vải lụa mỏng để hương hoa hồng lan tỏa tự nhiên theo từng bước chuyển động.'
  },
  {
    id: 'citrus-neroli',
    name: 'Citrus Neroli',
    subtitle: 'Ánh nắng ban mai xuyên qua vườn cam Địa Trung Hải tinh khiết',
    family: 'citrus',
    familyLabel: 'Cam Chanh Tươi Mát',
    concentration: 'Eau de Parfum • 20%',
    badge: 'Mới ra mắt',
    rating: '4.8',
    reviews: 74,
    longevityScore: 76,
    longevityLabel: '7–9 giờ',
    sillageScore: 72,
    sillageLabel: 'Thanh mát tự nhiên',
    image: 'assets/prod-neroli.jpg',
    gallery: [
      { src: 'assets/prod-neroli.jpg', caption: 'Chai Thủy Tinh' },
      { src: 'assets/hero-3.jpg', caption: 'Nắng Địa Trung Hải' },
      { src: 'assets/prod-ambre.jpg', caption: 'Nắng Vàng Ấm Áp' }
    ],
    volumes: [
      { ml: 30, price: 1750000 },
      { ml: 50, price: 2650000 },
      { ml: 100, price: 3750000 }
    ],
    notesSummary: 'Bergamot • Hoa cam Neroli • Cỏ Vetiver',
    pyramid: {
      top: { time: '0 – 30 phút', notes: ['Cam Bergamot Calabria', 'Chanh Vàng Amalfi', 'Lá Bạc Hà Nghiền'] },
      heart: { time: '30 phút – 3 giờ', notes: ['Hoa Cam Neroli Tunisia', 'Trà Trắng', 'Hoa Nhài Sambac'] },
      base: { time: '3 – 9 giờ', notes: ['Cỏ Hương Bài Haiti', 'Xạ Hương Sạch', 'Gỗ Bách Xù'] }
    },
    story: 'Được điều chế để xua tan cái nắng oi ả vùng nhiệt đới, Citrus Neroli giữ trọn vị thanh mát sảng khoái của vỏ cam tươi mà vẫn bền hương đáng kinh ngạc nhờ nền cỏ Vetiver.',
    specs: {
      origin: 'Calabria & Grasse',
      gender: 'Unisex (Mọi giới)',
      season: 'Xuân, Hè & Công sở',
      aging: 'Ủ lạnh 60 ngày',
      ingredients: 'Tinh dầu ép lạnh vỏ cam Bergamot, Hoa cam Neroli tự nhiên 20%.'
    },
    care: 'Xịt sau khi tắm khi da còn hơi ẩm hoặc kết hợp kem dưỡng không mùi để kéo dài độ tươi mát của nốt cam chanh suốt cả ngày.'
  },
  {
    id: 'santal-noir',
    name: 'Santal Noir',
    subtitle: 'Hơi ấm gỗ đàn hương kem mịn hòa quyện bạch đậu khấu cay nhẹ',
    family: 'woody',
    familyLabel: 'Gỗ & Trầm Phương Đông',
    concentration: 'Extrait de Parfum • 26%',
    badge: 'Bán chạy',
    rating: '4.9',
    reviews: 112,
    longevityScore: 91,
    longevityLabel: '11–13 giờ',
    sillageScore: 82,
    sillageLabel: 'Tỏa hương ấm áp',
    image: 'assets/prod-santal.jpg',
    gallery: [
      { src: 'assets/prod-santal.jpg', caption: 'Chai Hổ Phách Nâu' },
      { src: 'assets/prod-oud.jpg', caption: 'Bộ sưu tập Gỗ' },
      { src: 'assets/hero-1.jpg', caption: 'Không gian Atelier' }
    ],
    volumes: [
      { ml: 30, price: 2150000 },
      { ml: 50, price: 3250000 },
      { ml: 100, price: 4550000 }
    ],
    notesSummary: 'Đàn hương • Bạch đậu khấu • Hoa diên vĩ',
    pyramid: {
      top: { time: '0 – 30 phút', notes: ['Bạch Đậu Khấu Xanh', 'Quả Sung Chín', 'Tiêu Trắng'] },
      heart: { time: '30 phút – 4 giờ', notes: ['Hoa Diên Vĩ Florentine', 'Gỗ Tuyết Tùng Atlas', 'Trà Đen'] },
      base: { time: '4 – 13 giờ', notes: ['Gỗ Đàn Hương Kem', 'Đậu Tonka', 'Long Diên Hương'] }
    },
    story: 'Santal Noir là chiếc áo khoác len cashmere mềm mại trong tiết trời se lạnh. Vị kem béo nhẹ của gỗ đàn hương quyện cùng diên vĩ phấn mịn tạo cảm giác sang trọng đầy tinh tế.',
    specs: {
      origin: 'Grasse, Pháp',
      gender: 'Unisex',
      season: 'Quanh năm (Đẹp nhất Thu/Đông)',
      aging: 'Ủ lạnh 90 ngày',
      ingredients: 'Gỗ đàn hương Úc & Mysore bền vững, Diên vĩ tự nhiên 26%.'
    },
    care: 'Bảo quản chai trong hộp hoặc ngăn tủ tối màu. Nhiệt độ lý tưởng từ 18°C đến 24°C.'
  },
  {
    id: 'ambre-dore',
    name: 'Ambre Doré',
    subtitle: 'Vầng hào quang mật ong vàng óng, vani Bourbon và nhựa hương quý',
    family: 'amber',
    familyLabel: 'Hổ Phách Phương Đông',
    concentration: 'Extrait de Parfum • 27%',
    badge: 'Giới hạn',
    rating: '4.8',
    reviews: 64,
    longevityScore: 95,
    longevityLabel: '12–14 giờ',
    sillageScore: 90,
    sillageLabel: 'Tỏa hương cuốn hút',
    image: 'assets/prod-ambre.jpg',
    gallery: [
      { src: 'assets/prod-ambre.jpg', caption: 'Chai Vàng Champagne' },
      { src: 'assets/hero-1.jpg', caption: 'Ánh Nắng Hổ Phách' },
      { src: 'assets/prod-santal.jpg', caption: 'Nốt Gỗ Ấm' }
    ],
    volumes: [
      { ml: 30, price: 2350000 },
      { ml: 50, price: 3590000 },
      { ml: 100, price: 4990000 }
    ],
    notesSummary: 'Hổ phách vàng • Vani Bourbon • Mật ong rừng',
    pyramid: {
      top: { time: '0 – 30 phút', notes: ['Quýt Đỏ Ý', 'Rượu Rum Vàng', 'Quế Tích Lan'] },
      heart: { time: '30 phút – 4 giờ', notes: ['Mật Ong Hoa Rừng', 'Hoa Ngọc Lan Tây', 'Nhựa Benzoin Siam'] },
      base: { time: '4 – 14 giờ', notes: ['Hổ Phách Vàng', 'Vani Bourbon Madagascar', 'Hoắc Hương Sạch'] }
    },
    story: 'Như ánh nắng cuối chiều dát vàng lên mặt biển, Ambre Doré mang đến nguồn năng lượng ấm áp, xa hoa và gây thương nhớ ngay từ khoảnh khắc lướt qua.',
    specs: {
      origin: 'Grasse, Pháp',
      gender: 'Unisex',
      season: 'Thu, Đông & Tiệc tối',
      aging: 'Ủ lạnh 100 ngày',
      ingredients: 'Nhựa hương Benzoin, Vani Bourbon ủ nguyên trái 27%.'
    },
    care: 'Chỉ cần 2–3 lần xịt là đủ tỏa hương rạng rỡ cả buổi tối. Tránh xịt trực tiếp lên trang sức ngọc trai hoặc kim loại.'
  },
  {
    id: 'fleur-de-nuit',
    name: 'Fleur de Nuit',
    subtitle: 'Bản tình ca hoa huệ đêm, mận chín và hoắc hương mê hoặc',
    family: 'floral',
    familyLabel: 'Hoa Cỏ Quyến Rũ',
    concentration: 'Eau de Parfum • 24%',
    badge: 'Độc quyền',
    rating: '4.9',
    reviews: 89,
    longevityScore: 88,
    longevityLabel: '10–12 giờ',
    sillageScore: 84,
    sillageLabel: 'Nồng nàn bí ẩn',
    image: 'assets/prod-nuit.jpg',
    gallery: [
      { src: 'assets/prod-nuit.jpg', caption: 'Chai Tím Than' },
      { src: 'assets/hero-2.jpg', caption: 'Khu Vườn Đêm' },
      { src: 'assets/prod-rose.jpg', caption: 'Bộ Sưu Tập Hoa' }
    ],
    volumes: [
      { ml: 30, price: 2050000 },
      { ml: 50, price: 3150000 },
      { ml: 100, price: 4390000 }
    ],
    notesSummary: 'Hoa huệ đêm • Mận đen • Hoắc hương',
    pyramid: {
      top: { time: '0 – 30 phút', notes: ['Mận Đen Chín Mọng', 'Lý Chua Đen', 'Cam Đỏ'] },
      heart: { time: '30 phút – 4 giờ', notes: ['Hoa Huệ Đêm Ấn Độ', 'Hoa Nhài Đêm', 'Diên Vĩ Tím'] },
      base: { time: '4 – 12 giờ', notes: ['Hoắc Hương Indonesia', 'Vani Đen', 'Gỗ Mun'] }
    },
    story: 'Fleur de Nuit khắc họa vẻ đẹp bí ẩn của khu vườn hoa nở về đêm. Sự đối lập giữa vị ngọt mọng của mận đen và nét sắc sảo của hoa huệ tạo nên sức hút khó cưỡng.',
    specs: {
      origin: 'Grasse, Pháp',
      gender: 'Nữ tính sắc sảo / Unisex',
      season: 'Quanh năm (Đẹp nhất Buổi tối)',
      aging: 'Ủ lạnh 80 ngày',
      ingredients: 'Chiết xuất hoa huệ đêm & hoa nhài đêm tự nhiên 24%.'
    },
    care: 'Đậy kín nắp sau mỗi lần sử dụng để ngăn oxy hóa và giữ nguyên độ tươi mới của nốt hoa trắng.'
  }
];


