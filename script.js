// Navegación suave
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const targetId = this.getAttribute('href');
        if(targetId === '#') return;
        
        const targetElement = document.querySelector(targetId);
        if(targetElement) {
            window.scrollTo({
                top: targetElement.offsetTop - 70,
                behavior: 'smooth'
            });
        }
    });
});

// Manejo del formulario
document.getElementById('contactForm')?.addEventListener('submit', function(e) {
    e.preventDefault();
    
    const nombre = document.getElementById('nombre').value;
    const servicio = document.getElementById('servicio').value;
    const telefono = document.getElementById('telefono').value;
    const mensaje = document.getElementById('mensaje').value;
    
    // Aquí normalmente enviarías los datos a un servidor
    // Por ahora mostramos un mensaje de éxito
    alert(`¡Consulta enviada!\n\nGracias ${nombre}, la Dra. Daysi se comunicará con usted al ${telefono} para su consulta sobre ${servicio}.`);
    
    // Limpiar formulario
    this.reset();
    
    // Mostrar mensaje en consola
    console.log('Nueva consulta:', {nombre, servicio, telefono, mensaje});
});

// Navbar cambia color al hacer scroll
window.addEventListener('scroll', function() {
    const navbar = document.querySelector('.navbar');
    if (window.scrollY > 100) {
        navbar.style.boxShadow = '0 2px 10px rgba(0,0,0,0.2)';
    } else {
        navbar.style.boxShadow = 'none';
    }
});