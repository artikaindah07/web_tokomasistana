
const products={
1:{nama:"Cincin Premium",harga:1500000,gambar:"assets/cincin1.jpg",kategori:"Cincin",deskripsi:"Cincin premium dengan tampilan elegan untuk melengkapi penampilan."},
2:{nama:"Cincin Silver",harga:1750000,gambar:"assets/cincin2.jpg",kategori:"Cincin",deskripsi:"Cincin dengan desain anggun dan modern."},
3:{nama:"Cincin Minimalis",harga:1905000,gambar:"assets/cincin3.jpg",kategori:"Cincin",deskripsi:"Cincin minimalis yang cocok digunakan dalam berbagai kesempatan."},
4:{nama:"Cincin Permata",harga:1600000,gambar:"assets/cincin4.jpg",kategori:"Cincin",deskripsi:"Cincin dengan detail permata yang menarik."},
5:{nama:"Gelang Cute",harga:2550000,gambar:"assets/gelang1.jpg",kategori:"Gelang",deskripsi:"Gelang dengan desain manis untuk mempercantik pergelangan tangan."},
6:{nama:"Gelang Elegant",harga:3165000,gambar:"assets/gelang2.jpg",kategori:"Gelang",deskripsi:"Gelang berdesain elegan dan sederhana."},
7:{nama:"Gelang Mewah",harga:3475000,gambar:"assets/gelang3.jpg",kategori:"Gelang",deskripsi:"Gelang dengan tampilan mewah dan menawan."},
8:{nama:"Kalung Minimalis",harga:5485000,gambar:"assets/kalung1.jpg",kategori:"Kalung",deskripsi:"Kalung sederhana yang mudah dipadukan dengan berbagai gaya."},
9:{nama:"Kalung Aesthetic",harga:4995000,gambar:"assets/kalung2.jpg",kategori:"Kalung",deskripsi:"Kalung dengan tampilan cantik dan modern."},
10:{nama:"Kalung Kupu-Kupu",harga:5120000,gambar:"assets/kalung3.jpg",kategori:"Kalung",deskripsi:"Kalung dengan detail bentuk kupu-kupu."},
11:{nama:"Kalung Cute",harga:7145000,gambar:"assets/kalung4.jpg",kategori:"Kalung",deskripsi:"Kalung dengan detail ornamen yang manis."},
12:{nama:"Anting Emas",harga:2560000,gambar:"assets/anting11.jpg",kategori:"Anting",deskripsi:"Anting dengan tampilan elegan untuk berbagai acara."},
13:{nama:"Anting Silver",harga:3930000,gambar:"assets/anting22.jpg",kategori:"Anting",deskripsi:"Anting dengan desain modern dan menarik."},
14:{nama:"Anting Permata",harga:6150000,gambar:"assets/anting3.jpg",kategori:"Anting",deskripsi:"Anting dengan detail permata yang menawan."}
};
const rupiah=n=>"Rp "+Number(n).toLocaleString("id-ID");
function getCart(){return JSON.parse(localStorage.getItem("cart")||"[]")}
function saveCart(c){localStorage.setItem("cart",JSON.stringify(c));updateCartCount()}
function updateCartCount(){const el=document.getElementById("cart-count");if(el)el.textContent="("+getCart().length+")"}
function productCard(p,id){return `<article class="card"><img src="${p.gambar}" alt="${p.nama}"><h3>${p.nama}</h3><div class="price">${rupiah(p.harga)}</div><a class="btn" href="product.html?id=${id}">Lihat Detail</a></article>`}
function productRows(items){let html="";for(let i=0;i<items.length;i+=2){html+=`<div class="product-row">${items.slice(i,i+2).map(([id,p])=>productCard(p,id)).join("")}</div>`}return html}
document.addEventListener("DOMContentLoaded",()=>{
 updateCartCount();
 const featured=document.getElementById("featured-products");
 if(featured)featured.innerHTML=productRows([1,2,5,8].map(id=>[id,products[id]]));
 const all=document.getElementById("all-products");
 if(all){
  let filter="Semua",keyword="";
  const draw=()=>{const items=Object.entries(products).filter(([id,p])=>(filter==="Semua"||p.kategori===filter)&&p.nama.toLowerCase().includes(keyword));all.innerHTML=items.length?productRows(items):"<p>Produk tidak ditemukan.</p>"};
  draw();
  document.getElementById("search").addEventListener("input",e=>{keyword=e.target.value.toLowerCase();draw()});
  document.querySelectorAll("[data-filter]").forEach(b=>b.addEventListener("click",()=>{filter=b.dataset.filter;document.querySelectorAll("[data-filter]").forEach(x=>x.classList.toggle("active",x===b));draw()}));
 }
 const detail=document.getElementById("detail-product");
 if(detail){const id=new URLSearchParams(location.search).get("id"),p=products[id];detail.innerHTML=p?`<article class="product-detail"><img src="${p.gambar}" alt="${p.nama}"><div><div class="eyebrow">${p.kategori}</div><h2>${p.nama}</h2><p>${p.deskripsi}</p><h3>${rupiah(p.harga)}</h3><button onclick="addToCart(${id})">Tambah ke Keranjang</button><button onclick="buyNow(${id})">Beli Sekarang</button><p><a href="menu.html" style="color:#8b650d">← Kembali ke menu</a></p></div></article>`:"<h2>Produk tidak ditemukan</h2>"}
});
function addToCart(id){const c=getCart();c.push({...products[id],id:Number(id)});saveCart(c);alert("Produk berhasil ditambahkan ke keranjang.");}
function buyNow(id){const p=products[id];const msg=`Halo, saya ingin memesan:\\n${p.nama}\\nHarga: ${rupiah(p.harga)}`;window.open("https://wa.me/6282177590125?text="+encodeURIComponent(msg),"_blank")}
