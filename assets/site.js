(function(){var t=localStorage.getItem('ia-theme');if(t)document.documentElement.dataset.theme=t;
document.addEventListener('click',function(e){if(e.target.matches('[data-theme-toggle]')){var n=document.documentElement.dataset.theme==='dark'?'light':'dark';document.documentElement.dataset.theme=n;localStorage.setItem('ia-theme',n);e.target.setAttribute('aria-pressed',n==='dark')}});
var map={'#produto-validacao':'produto/','#repos':'auditorias/','#fontes':'fontes-e-metodo/'};
if(location.pathname.endsWith('/comunidade-ia/')&&map[location.hash])location.replace(map[location.hash]);
else if(location.pathname.endsWith('/comunidade-ia/')&&location.hash.length>1)location.replace('noticias/'+location.hash);
})();
