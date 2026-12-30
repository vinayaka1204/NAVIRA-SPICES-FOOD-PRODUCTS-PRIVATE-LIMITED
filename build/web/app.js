/* ==========================================================================
   NAVIRA SPICES & FOOD PRODUCTS PRIVATE LIMITED
   Interactive Corporate Website Controller (5-Product Streamlined Catalogue)
   ========================================================================== */

(() => {
  'use strict';

  // State
  let activeCategory = 'All Products';
  let searchQuery = '';
  let filteredProducts = [...NAVIRA_PRODUCTS];
  const selectedVariantByProduct = {};
  NAVIRA_PRODUCTS.forEach(p => {
    selectedVariantByProduct[p.id] = p.varieties[0]?.id || '';
  });

  let activeModalIndex = -1;
  let selectedSize = '';

  let activeGalleryCat = 'All';
  let filteredGallery = [...NAVIRA_GALLERY];
  let activeLightboxIndex = -1;

  // DOM Helpers
  const $ = (sel, root = document) => root.querySelector(sel);
  const $$ = (sel, root = document) => Array.from(root.querySelectorAll(sel));
  const esc = (str) => String(str)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');

  const getActiveVariant = (p) => {
    const vid = selectedVariantByProduct[p.id];
    return p.varieties.find(v => v.id === vid) || p.varieties[0];
  };

  const buildWhatsAppUrl = (message) =>
    `https://wa.me/${NAVIRA_CONFIG.whatsappNumber}?text=${encodeURIComponent(message)}`;

  const buildMailtoUrl = (subject, body) =>
    `mailto:${NAVIRA_CONFIG.email}?subject=${encodeURIComponent(subject)}&body=${encodeURIComponent(body)}`;

  // --------------------------------------------------------------------------
  // Loader
  // --------------------------------------------------------------------------
  window.addEventListener('load', () => {
    const loader = $('#page-loader');
    if (loader) setTimeout(() => loader.classList.add('hidden'), 260);
  });
  setTimeout(() => {
    const loader = $('#page-loader');
    if (loader) loader.classList.add('hidden');
  }, 2400);

  // --------------------------------------------------------------------------
  // Scroll Progress, Sticky Navbar, Active Link & Back to Top
  // --------------------------------------------------------------------------
  const navbar = $('#navbar');
  const progressBar = $('#scroll-progress');
  const backToTop = $('#back-to-top');
  const navLinks = $$('.nav-links a[href^="#"]');
  const sections = navLinks.map(a => $(a.getAttribute('href'))).filter(Boolean);

  function onScroll() {
    const scrollY = window.scrollY;
    const docHeight = document.documentElement.scrollHeight - window.innerHeight;
    const pct = docHeight > 0 ? Math.min(100, (scrollY / docHeight) * 100) : 0;

    if (progressBar) progressBar.style.width = pct + '%';
    if (navbar) navbar.classList.toggle('scrolled', scrollY > 48);
    if (backToTop) backToTop.classList.toggle('show', scrollY > 520);

    let currentId = sections[0]?.id || 'home';
    for (const sec of sections) {
      if (sec.getBoundingClientRect().top <= 160) currentId = sec.id;
    }
    navLinks.forEach(a => {
      a.classList.toggle('active', a.getAttribute('href') === '#' + currentId);
    });
  }

  window.addEventListener('scroll', onScroll, { passive: true });
  onScroll();

  backToTop?.addEventListener('click', () => {
    window.scrollTo({ top: 0, behavior: 'smooth' });
  });

  // --------------------------------------------------------------------------
  // Mobile Drawer
  // --------------------------------------------------------------------------
  const drawer = $('#mobile-drawer');
  const openDrawerBtn = $('#nav-toggle');
  const closeDrawerBtn = $('#drawer-close');
  const drawerBackdrop = $('#drawer-backdrop');

  function toggleDrawer(open) {
    if (!drawer) return;
    drawer.classList.toggle('open', open);
    drawer.setAttribute('aria-hidden', String(!open));
    document.body.style.overflow = open ? 'hidden' : '';
    openDrawerBtn?.setAttribute('aria-expanded', String(open));
  }

  openDrawerBtn?.addEventListener('click', () => toggleDrawer(true));
  closeDrawerBtn?.addEventListener('click', () => toggleDrawer(false));
  drawerBackdrop?.addEventListener('click', () => toggleDrawer(false));
  $$('.drawer-links a').forEach(link => link.addEventListener('click', () => toggleDrawer(false)));

  // --------------------------------------------------------------------------
  // Scroll Reveal & Animated Counters
  // --------------------------------------------------------------------------
  const revealObserver = new IntersectionObserver((entries, obs) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('visible');
        obs.unobserve(entry.target);
      }
    });
  }, { threshold: 0.1, rootMargin: '0px 0px -20px 0px' });

  function observeReveals(root = document) {
    $$('.reveal:not(.visible)', root).forEach(el => revealObserver.observe(el));
  }
  observeReveals();

  const counterObserver = new IntersectionObserver((entries, obs) => {
    entries.forEach(entry => {
      if (!entry.isIntersecting) return;
      const el = entry.target;
      const target = Number(el.dataset.target || 0);
      const suffix = el.dataset.suffix || '';
      const duration = 1200;
      const start = performance.now();

      function tick(now) {
        const progress = Math.min(1, (now - start) / duration);
        const eased = 1 - Math.pow(1 - progress, 3);
        el.textContent = Math.round(target * eased) + suffix;
        if (progress < 1) requestAnimationFrame(tick);
      }
      requestAnimationFrame(tick);
      obs.unobserve(el);
    });
  }, { threshold: 0.3 });

  $$('.stat-num[data-target]').forEach(el => counterObserver.observe(el));

  // --------------------------------------------------------------------------
  // 5-Product Catalogue Rendering, Category Filters & Search
  // --------------------------------------------------------------------------
  const productsGrid = $('#products-grid');
  const productCountEl = $('#product-count');
  const catTabsWrap = $('#category-tabs');
  const searchInput = $('#product-search');
  const inquiryProductSelect = $('#inq-product');

  function renderCategoryTabs() {
    if (!catTabsWrap) return;
    catTabsWrap.innerHTML = NAVIRA_CATEGORIES.map(cat => `
      <button type="button" class="cat-tab ${cat === activeCategory ? 'active' : ''}" data-category="${esc(cat)}">
        ${esc(cat)}
      </button>
    `).join('');

    $$('.cat-tab', catTabsWrap).forEach(btn => {
      btn.addEventListener('click', () => {
        activeCategory = btn.dataset.category;
        $$('.cat-tab', catTabsWrap).forEach(b => b.classList.toggle('active', b === btn));
        applyProductFilters();
      });
    });
  }

  function populateInquirySelect() {
    if (!inquiryProductSelect) return;
    const opts = [
      '<option value="">Select a product or variety...</option>',
      '<option value="Cardamom – Green Cardamom">Cardamom – Green Cardamom</option>',
      '<option value="Cardamom – White Cardamom">Cardamom – White Cardamom</option>',
      '<option value="Black Pepper – Bold Black Pepper (Large Size)">Black Pepper – Bold Black Pepper (Large Size)</option>',
      '<option value="Black Pepper – Standard Black Pepper (Small Size)">Black Pepper – Standard Black Pepper (Small Size)</option>',
      '<option value="Natural Honey">Natural Honey</option>',
      '<option value="Coorg Arabica Coffee Beans">Coorg Arabica Coffee Beans</option>',
      '<option value="Coorg Robusta Coffee Beans">Coorg Robusta Coffee Beans</option>',
      '<option value="Bulk Spices / Mixed Order">Bulk Spices / Mixed Order</option>'
    ];
    inquiryProductSelect.innerHTML = opts.join('');
  }

  function applyProductFilters() {
    const q = searchQuery.trim().toLowerCase();
    filteredProducts = NAVIRA_PRODUCTS.filter(p => {
      const catOk = activeCategory === 'All Products' || p.category === activeCategory;
      const variantText = p.varieties.map(v => `${v.name} ${v.description} ${v.notes}`).join(' ');
      const textOk = !q ||
        p.name.toLowerCase().includes(q) ||
        p.category.toLowerCase().includes(q) ||
        p.origin.toLowerCase().includes(q) ||
        p.description.toLowerCase().includes(q) ||
        variantText.toLowerCase().includes(q);
      return catOk && textOk;
    });
    renderProducts();
  }

  function buildProductWaMessage(p, v, size) {
    return `Hello Navira Spices & Food Products,\n\n` +
      `I would like to inquire about:\n` +
      `• Product: ${p.name}\n` +
      `• Variety / Grade: ${v.name}\n` +
      `• Origin: ${p.origin}\n` +
      (size ? `• Pack Size: ${size}\n` : '') +
      `\nPlease share pricing, availability, and delivery details.`;
  }

  function renderProducts() {
    if (!productsGrid) return;
    if (productCountEl) {
      productCountEl.textContent = `Showing ${filteredProducts.length} of ${NAVIRA_PRODUCTS.length} main products`;
    }

    if (filteredProducts.length === 0) {
      productsGrid.innerHTML = `
        <div style="grid-column:1/-1;text-align:center;padding:56px 20px;background:#fff;border-radius:18px;border:1px solid var(--border-light);">
          <h3 style="font-family:var(--font-serif);font-size:1.35rem;margin-bottom:8px;">No matching products found</h3>
          <p style="color:var(--text-secondary);margin-bottom:18px;">Try another keyword or clear your active filter.</p>
          <button type="button" class="btn btn-dark btn-sm" id="reset-filters-btn">Show All Products</button>
        </div>
      `;
      $('#reset-filters-btn')?.addEventListener('click', () => {
        activeCategory = 'All Products';
        searchQuery = '';
        if (searchInput) searchInput.value = '';
        renderCategoryTabs();
        applyProductFilters();
      });
      return;
    }

    productsGrid.innerHTML = filteredProducts.map((p, idx) => {
      const v = getActiveVariant(p);
      const badgeClass = p.category === 'Natural Honey'
        ? 'badge-gold'
        : p.category === 'Whole Spices'
          ? 'badge-green'
          : 'badge-dark';
      const hasMultiple = p.varieties.length > 1;
      const waMsg = buildProductWaMessage(p, v, p.sizes[0]);

      return `
        <article class="product-card reveal" data-product-card="${esc(p.id)}" style="transition-delay:${idx * 60}ms">
          <div class="product-img-wrap">
            <img src="${esc(v.imageUrl)}" alt="${esc(v.name)}" loading="lazy" class="card-main-img" />
            <div class="product-badges">
              <span class="badge ${badgeClass}">${esc(p.category)}</span>
              <span class="badge badge-dark">${esc(p.badgeLabel)}</span>
            </div>
          </div>
          <div class="product-body">
            <div class="product-origin-row">
              <span>${esc(p.origin)}</span>
              <span class="product-rating" style="color:var(--accent-forest);font-size:0.74rem;text-transform:uppercase;letter-spacing:0.06em;">${esc(v.form)}</span>
            </div>
            <h3 class="product-title">${esc(p.name)}</h3>
            <p class="product-desc card-desc-text">${esc(v.description)}</p>

            ${hasMultiple ? `
              <div class="card-variant-wrap">
                <span class="card-variant-label">${esc(p.variantLabel)}</span>
                <div class="card-variant-row" role="group" aria-label="${esc(p.variantLabel)} for ${esc(p.name)}">
                  ${p.varieties.map(opt => `
                    <button type="button"
                      class="card-variant-btn ${opt.id === v.id ? 'active' : ''}"
                      data-prod-id="${esc(p.id)}"
                      data-var-id="${esc(opt.id)}">
                      ${esc(opt.shortLabel)}
                    </button>
                  `).join('')}
                </div>
              </div>
            ` : `
              <div class="product-specs-mini">
                ${p.sizes.map(s => `<span class="spec-pill">${esc(s)}</span>`).join('')}
              </div>
            `}

            <div class="product-footer">
              <div class="product-price">
                <span class="price-current" style="font-size:1.05rem;color:var(--accent-caramel-dark);">Price on Inquiry</span>
              </div>
              <div class="product-card-actions">
                <button type="button" class="btn btn-outline btn-sm" data-view-id="${esc(p.id)}">Details</button>
                <a class="btn btn-whatsapp btn-sm card-wa-link" href="${esc(buildWhatsAppUrl(waMsg))}" target="_blank" rel="noopener noreferrer" aria-label="Inquire about ${esc(v.name)} on WhatsApp">
                  WhatsApp
                </a>
              </div>
            </div>
          </div>
        </article>
      `;
    }).join('');

    // Wire variety/grade selectors on cards (smooth instant swap of image, desc, form & WhatsApp link)
    $$('.card-variant-btn', productsGrid).forEach(btn => {
      btn.addEventListener('click', () => {
        const pid = btn.dataset.prodId;
        const vid = btn.dataset.varId;
        const product = NAVIRA_PRODUCTS.find(item => item.id === pid);
        if (!product) return;
        selectedVariantByProduct[pid] = vid;
        const variant = getActiveVariant(product);
        const card = btn.closest('.product-card');
        if (!card) return;

        $$('.card-variant-btn', card).forEach(b => b.classList.toggle('active', b === btn));
        const img = $('.card-main-img', card);
        if (img) {
          img.src = variant.imageUrl;
          img.alt = variant.name;
        }
        const desc = $('.card-desc-text', card);
        if (desc) desc.textContent = variant.description;
        const formTag = $('.product-rating', card);
        if (formTag) formTag.textContent = variant.form;
        const waLink = $('.card-wa-link', card);
        if (waLink) waLink.href = buildWhatsAppUrl(buildProductWaMessage(product, variant, product.sizes[0]));
      });
    });

    $$('[data-view-id]', productsGrid).forEach(btn => {
      btn.addEventListener('click', () => {
        const idx = filteredProducts.findIndex(p => p.id === btn.dataset.viewId);
        if (idx !== -1) openProductModal(idx);
      });
    });

    observeReveals(productsGrid);
  }

  searchInput?.addEventListener('input', (e) => {
    searchQuery = e.target.value;
    applyProductFilters();
  });

  // --------------------------------------------------------------------------
  // Product Detail Modal
  // --------------------------------------------------------------------------
  const productModal = $('#product-modal');
  const productModalBody = $('#product-modal-body');

  function openProductModal(idx) {
    activeModalIndex = idx;
    const p = filteredProducts[idx];
    if (!p || !productModal || !productModalBody) return;

    selectedSize = p.sizes[0] || '';
    renderProductModalContent(p);
    const dialog = $('.modal-dialog', productModal);
    if (dialog) dialog.scrollTop = 0;
    productModal.classList.add('open');
    productModal.setAttribute('aria-hidden', 'false');
    document.body.style.overflow = 'hidden';
  }

  function renderProductModalContent(p) {
    const v = getActiveVariant(p);

    const updateModalLinks = () => {
      const currentV = getActiveVariant(p);
      const waBtn = $('#modal-wa-btn');
      const emBtn = $('#modal-em-btn');
      const msg = buildProductWaMessage(p, currentV, selectedSize);
      if (waBtn) waBtn.href = buildWhatsAppUrl(msg);
      if (emBtn) emBtn.href = buildMailtoUrl(`Product Inquiry - ${p.name} (${currentV.name})`, msg);
    };

    const specEntries = Object.entries(p.specs || {});

    productModalBody.innerHTML = `
      <div class="product-modal-grid">
        <div class="product-modal-img">
          <img id="modal-main-img" src="${esc(v.imageUrl)}" alt="${esc(v.name)}" />
        </div>
        <div class="product-modal-body">
          <span class="eyebrow" style="margin-bottom:8px;">${esc(p.category)} • ${esc(p.origin)}</span>
          <h2 style="font-family:var(--font-serif);font-size:1.75rem;line-height:1.2;margin-bottom:6px;">${esc(p.name)}</h2>
          <p id="modal-variant-title" style="font-weight:700;color:var(--accent-caramel-dark);font-size:0.95rem;margin-bottom:12px;">${esc(v.name)}</p>
          <p id="modal-variant-desc" style="color:var(--text-secondary);font-size:0.94rem;line-height:1.65;">${esc(v.description)}</p>

          <div class="modal-specs">
            ${specEntries.map(([k, val]) => `
              <div class="modal-spec-box"><small>${esc(k)}</small><strong>${esc(val)}</strong></div>
            `).join('')}
            <div class="modal-spec-box"><small>Notes / Profile</small><strong id="modal-variant-notes">${esc(v.notes)}</strong></div>
            <div class="modal-spec-box"><small>Form</small><strong id="modal-variant-form">${esc(v.form)}</strong></div>
          </div>

          ${p.varieties.length > 1 ? `
            <span class="option-label">${esc(p.variantLabel)}</span>
            <div class="option-pills" id="modal-varieties">
              ${p.varieties.map(opt => `
                <button type="button" class="option-pill ${opt.id === v.id ? 'selected' : ''}" data-vid="${esc(opt.id)}">
                  ${esc(opt.name)}
                </button>
              `).join('')}
            </div>
          ` : ''}

          <span class="option-label">Packaging Options</span>
          <div class="option-pills" id="modal-sizes">
            ${p.sizes.map(s => `<button type="button" class="option-pill ${s === selectedSize ? 'selected' : ''}" data-size="${esc(s)}">${esc(s)}</button>`).join('')}
          </div>

          <p style="font-size:0.78rem;color:var(--text-muted);margin-top:12px;">
            ${esc(p.packaging)}
          </p>

          <div style="display:flex;flex-wrap:wrap;gap:10px;margin-top:18px;">
            <a id="modal-wa-btn" class="btn btn-whatsapp btn-sm" target="_blank" rel="noopener noreferrer">Inquire on WhatsApp</a>
            <a id="modal-em-btn" class="btn btn-dark btn-sm">Send Email Inquiry</a>
          </div>

          <div class="modal-nav-row">
            <button type="button" class="btn btn-outline btn-sm" id="modal-prev-btn">← Previous</button>
            <button type="button" class="btn btn-outline btn-sm" id="modal-next-btn">Next →</button>
          </div>
        </div>
      </div>
    `;

    updateModalLinks();

    $$('#modal-varieties .option-pill').forEach(btn => {
      btn.addEventListener('click', () => {
        selectedVariantByProduct[p.id] = btn.dataset.vid;
        const nv = getActiveVariant(p);
        $$('#modal-varieties .option-pill').forEach(b => b.classList.toggle('selected', b === btn));
        const img = $('#modal-main-img');
        if (img) { img.src = nv.imageUrl; img.alt = nv.name; }
        const vt = $('#modal-variant-title');
        if (vt) vt.textContent = nv.name;
        const vd = $('#modal-variant-desc');
        if (vd) vd.textContent = nv.description;
        const vn = $('#modal-variant-notes');
        if (vn) vn.textContent = nv.notes;
        const vf = $('#modal-variant-form');
        if (vf) vf.textContent = nv.form;
        updateModalLinks();
        renderProducts();
      });
    });

    $$('#modal-sizes .option-pill').forEach(btn => {
      btn.addEventListener('click', () => {
        selectedSize = btn.dataset.size;
        $$('#modal-sizes .option-pill').forEach(b => b.classList.toggle('selected', b === btn));
        updateModalLinks();
      });
    });

    $('#modal-prev-btn')?.addEventListener('click', () => {
      openProductModal((activeModalIndex - 1 + filteredProducts.length) % filteredProducts.length);
    });
    $('#modal-next-btn')?.addEventListener('click', () => {
      openProductModal((activeModalIndex + 1) % filteredProducts.length);
    });
  }

  function closeProductModal() {
    if (!productModal) return;
    productModal.classList.remove('open');
    productModal.setAttribute('aria-hidden', 'true');
    document.body.style.overflow = '';
  }

  $('#product-modal-close')?.addEventListener('click', closeProductModal);
  $('#product-modal-backdrop')?.addEventListener('click', closeProductModal);

  // --------------------------------------------------------------------------
  // Origins Google Maps Chips
  // --------------------------------------------------------------------------
  const originsWrap = $('#origin-chips');
  if (originsWrap) {
    originsWrap.innerHTML = NAVIRA_ORIGINS.map(o => {
      const url = 'https://www.google.com/maps/search/?api=1&query=' + encodeURIComponent(o.query);
      return `
        <a class="origin-chip" href="${esc(url)}" target="_blank" rel="noopener noreferrer">
          <span>
            <strong>${esc(o.name)}</strong><br>
            <span style="font-size:0.78rem;color:var(--text-muted);font-weight:500;">${esc(o.note)}</span>
          </span>
          <small>Maps ↗</small>
        </a>
      `;
    }).join('');
  }

  // --------------------------------------------------------------------------
  // Gallery & Lightbox
  // --------------------------------------------------------------------------
  const galleryFiltersWrap = $('#gallery-filters');
  const galleryGrid = $('#gallery-grid');
  const lightbox = $('#lightbox-modal');
  const lightboxImg = $('#lightbox-img');
  const lightboxCap = $('#lightbox-caption');

  const galleryCats = ['All', ...new Set(NAVIRA_GALLERY.map(g => g.category))];

  function renderGalleryFilters() {
    if (!galleryFiltersWrap) return;
    galleryFiltersWrap.innerHTML = galleryCats.map(cat => `
      <button type="button" class="cat-tab ${cat === activeGalleryCat ? 'active' : ''}" data-gcat="${esc(cat)}">
        ${esc(cat)}
      </button>
    `).join('');

    $$('.cat-tab', galleryFiltersWrap).forEach(btn => {
      btn.addEventListener('click', () => {
        activeGalleryCat = btn.dataset.gcat;
        $$('.cat-tab', galleryFiltersWrap).forEach(b => b.classList.toggle('active', b === btn));
        filteredGallery = activeGalleryCat === 'All'
          ? [...NAVIRA_GALLERY]
          : NAVIRA_GALLERY.filter(g => g.category === activeGalleryCat);
        renderGallery();
      });
    });
  }

  function renderGallery() {
    if (!galleryGrid) return;
    galleryGrid.innerHTML = filteredGallery.map((g, idx) => `
      <div class="gallery-item reveal" data-gidx="${idx}" tabindex="0" role="button" aria-label="View image: ${esc(g.title)}">
        <img src="${esc(g.src)}" alt="${esc(g.title)}" loading="lazy" />
        <div class="gallery-caption">
          <strong>${esc(g.title)}</strong>
          <span>${esc(g.category)}</span>
        </div>
      </div>
    `).join('');

    $$('.gallery-item', galleryGrid).forEach(item => {
      const open = () => openLightbox(Number(item.dataset.gidx));
      item.addEventListener('click', open);
      item.addEventListener('keydown', e => {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          open();
        }
      });
    });

    observeReveals(galleryGrid);
  }

  function openLightbox(idx) {
    activeLightboxIndex = idx;
    const item = filteredGallery[idx];
    if (!item || !lightbox || !lightboxImg || !lightboxCap) return;
    lightboxImg.src = item.src;
    lightboxImg.alt = item.title;
    lightboxCap.textContent = `${item.title} — ${item.category}`;
    lightbox.classList.add('open');
    lightbox.setAttribute('aria-hidden', 'false');
    document.body.style.overflow = 'hidden';
  }

  function closeLightbox() {
    if (!lightbox) return;
    lightbox.classList.remove('open');
    lightbox.setAttribute('aria-hidden', 'true');
    document.body.style.overflow = '';
  }

  $('#lightbox-close')?.addEventListener('click', closeLightbox);
  $('#lightbox-backdrop')?.addEventListener('click', closeLightbox);
  $('#lightbox-prev')?.addEventListener('click', () => {
    openLightbox((activeLightboxIndex - 1 + filteredGallery.length) % filteredGallery.length);
  });
  $('#lightbox-next')?.addEventListener('click', () => {
    openLightbox((activeLightboxIndex + 1) % filteredGallery.length);
  });

  document.addEventListener('keydown', e => {
    if (e.key === 'Escape') {
      closeProductModal();
      closeLightbox();
      toggleDrawer(false);
    }
    if (lightbox?.classList.contains('open')) {
      if (e.key === 'ArrowLeft') openLightbox((activeLightboxIndex - 1 + filteredGallery.length) % filteredGallery.length);
      if (e.key === 'ArrowRight') openLightbox((activeLightboxIndex + 1) % filteredGallery.length);
    }
  });

  // --------------------------------------------------------------------------
  // Business Inquiry Form (Real WhatsApp & Email Dispatch)
  // --------------------------------------------------------------------------
  const form = $('#inquiry-form');
  const feedback = $('#form-feedback');

  function validateForm() {
    const fields = [
      { id: 'inq-name', check: v => v.trim().length >= 2 },
      { id: 'inq-email', check: v => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v.trim()) },
      { id: 'inq-phone', check: v => v.replace(/\D/g, '').length >= 8 },
      { id: 'inq-product', check: v => v.trim().length > 0 },
      { id: 'inq-qty', check: v => v.trim().length > 0 },
      { id: 'inq-message', check: v => v.trim().length >= 8 }
    ];

    let valid = true;
    const data = {};
    fields.forEach(({ id, check }) => {
      const input = $('#' + id);
      if (!input) return;
      const group = input.closest('.form-group');
      const ok = check(input.value);
      group?.classList.toggle('has-error', !ok);
      if (!ok) valid = false;
      data[id] = input.value.trim();
    });
    return { valid, data };
  }

  function composeInquiryText(data) {
    return `NAVIRA SPICES & FOOD PRODUCTS — BUSINESS INQUIRY\n\n` +
      `Customer Name: ${data['inq-name']}\n` +
      `Email: ${data['inq-email']}\n` +
      `Phone: ${data['inq-phone']}\n` +
      `Product Interested In: ${data['inq-product']}\n` +
      `Quantity Required: ${data['inq-qty']}\n\n` +
      `Message:\n${data['inq-message']}`;
  }

  function showFeedback(msg) {
    if (!feedback) return;
    feedback.textContent = msg;
    feedback.classList.add('show');
  }

  form?.addEventListener('submit', e => {
    e.preventDefault();
    const { valid, data } = validateForm();
    if (!valid) {
      showFeedback('Please correct the highlighted fields before sending your inquiry.');
      return;
    }
    const text = composeInquiryText(data);
    window.open(buildWhatsAppUrl(text), '_blank', 'noopener,noreferrer');
    showFeedback('Your inquiry has been prepared and opened in WhatsApp (+91 7975725515). Click Send in WhatsApp to complete delivery.');
  });

  $('#btn-send-email')?.addEventListener('click', () => {
    const { valid, data } = validateForm();
    if (!valid) {
      showFeedback('Please correct the highlighted fields before sending your email inquiry.');
      return;
    }
    const subject = `Business Inquiry - ${data['inq-product']} (${data['inq-name']})`;
    const body = composeInquiryText(data);
    window.location.href = buildMailtoUrl(subject, body);
    showFeedback('Your default email client has been opened with a pre-filled inquiry to vinyakakv586@gmail.com.');
  });

  const yearEl = $('#current-year');
  if (yearEl) yearEl.textContent = String(new Date().getFullYear());

  renderCategoryTabs();
  populateInquirySelect();
  applyProductFilters();
  renderGalleryFilters();
  renderGallery();
})();
