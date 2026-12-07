// Dropdown nav toggle
document.querySelectorAll('.dropdown').forEach(dd=>{
  const trigger = dd.querySelector('.dropdown-trigger');
  trigger.addEventListener('click', (e)=>{
    e.stopPropagation();
    const isOpen = dd.classList.contains('open');
    document.querySelectorAll('.dropdown.open').forEach(o=>o.classList.remove('open'));
    if(!isOpen) dd.classList.add('open');
  });
});
document.addEventListener('click', ()=>{
  document.querySelectorAll('.dropdown.open').forEach(o=>o.classList.remove('open'));
});
document.addEventListener('keydown', (e)=>{
  if(e.key === 'Escape'){
    document.querySelectorAll('.dropdown.open').forEach(o=>o.classList.remove('open'));
  }
});

// Mobile menu button opens the dropdown menu as a simple fallback
document.querySelectorAll('.menu-btn').forEach(btn=>{
  btn.addEventListener('click', (e)=>{
    e.stopPropagation();
    const dd = document.querySelector('.dropdown');
    if(dd) dd.classList.toggle('open');
  });
});

// Scroll reveal
const io = new IntersectionObserver((entries)=>{
  entries.forEach(e=>{ if(e.isIntersecting){ e.target.classList.add('in'); io.unobserve(e.target); } });
},{threshold:0.15});
document.querySelectorAll('.reveal').forEach(el => io.observe(el));


