# app.R - Página Web Dra. Daysi Luján Huamán - CON IMÁGENES
# Crear carpeta 'www' y copiar las imágenes allí antes de ejecutar
install.packages(c("shiny", "bslib", "htmltools", "shinyWidgets"))

library(shiny)
library(bslib)
library(htmltools)
library(shinyWidgets)

# Definir tema profesional con colores corporativos
tema_legal <- bs_theme(
  version = 5,
  bootswatch = "lux",
  primary = "#1e3a5f",    # Azul marino del logo
  secondary = "#d4af37",  # Dorado elegante
  base_font = font_google("Roboto"),
  heading_font = font_google("Playfair Display"),
  "navbar-bg" = "#1e3a5f",
  "enable-rounded" = "true",
  "enable-shadows" = "true"
)

ui <- page_fluid(
  theme = tema_legal,
  
  # Tags para metadatos y CSS adicional
  tags$head(
    tags$meta(charset = "UTF-8"),
    tags$meta(name = "viewport", content = "width=device-width, initial-scale=1.0"),
    tags$title("Dra. Daysi Luján H. | Conciliadora Extrajudicial & Abogada"),
    tags$link(rel = "stylesheet", href = "https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"),
    tags$style(HTML("
      .hero-section {
        background: linear-gradient(135deg, #1e3a5f 0%, #2c5282 100%);
        color: white;
        padding: 4rem 0;
        position: relative;
        overflow: hidden;
      }
      .hero-badge {
        background: rgba(212, 175, 55, 0.2);
        border: 1px solid #d4af37;
        color: #d4af37;
        padding: 0.5rem 1rem;
        border-radius: 50px;
        display: inline-block;
        margin-bottom: 1rem;
      }
      .service-card {
        transition: all 0.3s ease;
        border: none;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        height: 100%;
      }
      .service-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 10px 25px rgba(30, 58, 95, 0.2);
      }
      .icon-box {
        width: 60px;
        height: 60px;
        background: linear-gradient(135deg, #1e3a5f, #2c5282);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-size: 1.5rem;
        margin-bottom: 1rem;
      }
      .whatsapp-float {
        position: fixed;
        bottom: 20px;
        right: 20px;
        background: #25d366;
        color: white;
        border-radius: 50%;
        width: 60px;
        height: 60px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 2rem;
        box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        z-index: 1000;
        animation: pulse 2s infinite;
        text-decoration: none;
      }
      @keyframes pulse {
        0% { transform: scale(1); }
        50% { transform: scale(1.1); }
        100% { transform: scale(1); }
      }
      .contact-banner {
        background: #1e3a5f;
        color: #d4af37;
        padding: 0.5rem;
        text-align: center;
        font-weight: bold;
      }
      .phone-highlight {
        color: #25d366;
        font-size: 1.2rem;
      }
      .section-title {
        position: relative;
        padding-bottom: 1rem;
        margin-bottom: 2rem;
      }
      .section-title::after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 50%;
        transform: translateX(-50%);
        width: 80px;
        height: 3px;
        background: #d4af37;
      }
      .logo-nav {
        height: 40px;
        width: 40px;
        border-radius: 50%;
        object-fit: cover;
        border: 2px solid #d4af37;
      }
      .img-hero {
        max-height: 500px; 
        border-radius: 20px; 
        box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        object-fit: cover;
      }
      .img-about {
        width: 250px; 
        height: 250px; 
        object-fit: cover; 
        border-radius: 50%; 
        border: 5px solid #d4af37;
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
      }
    "))
  ),
  
  # Banner superior 24 horas
  div(class = "contact-banner",
      span(icon("phone"), " ATENCIÓN 24 HORAS "),
      span(class = "phone-highlight", "989 403 207"),
      span(" | Dra. Daysi Luján H.")
  ),
  
  # Navegación con logo
  page_navbar(
    title = div(
      style = "display: flex; align-items: center; gap: 10px;",
      img(src = "insignia.jpeg", class = "logo-nav"),  # LOGO INSIGNIA
      span("Dra. Daysi Luján", style = "font-weight: bold;")
    ),
    bg = "#1e3a5f",
    inverse = TRUE,
    position = "fixed-top",
    nav_item(a("Inicio", href = "#inicio")),
    nav_item(a("Servicios", href = "#servicios")),
    nav_item(a("Sobre Mí", href = "#sobre-mi")),
    nav_item(a("Contacto", href = "#contacto"))
  ),
  
  # Hero Section con imagen de la Dra. Daysi
  div(class = "hero-section", id = "inicio",
      div(class = "container",
          div(class = "row align-items-center",
              div(class = "col-md-6",
                  div(class = "hero-badge", 
                      icon("certificate"), " CONCILIADORA EXTRAJUDICIAL REG. N° 88026"),
                  h1(class = "display-4 mb-3", "Asesoría Legal Especializada"),
                  h2(class = "h4 mb-4", style = "color: #d4af37;", "Derecho de Familia, Civil, Penal y Laboral"),
                  p(class = "lead", "Resolución efectiva de conflictos con ética, rapidez y resultados tangibles. Especialista en Conciliación Extrajudicial y Procesos Familiares."),
                  div(class = "mt-4",
                      actionButton("btn_whatsapp", "Consultar por WhatsApp", 
                                   icon = icon("whatsapp"), 
                                   class = "btn-success btn-lg me-2"),
                      actionButton("btn_llamar", "Llamar Ahora", 
                                   icon = icon("phone"), 
                                   class = "btn-outline-light btn-lg")
                  ),
                  div(class = "mt-4 pt-3", style = "border-top: 1px solid rgba(255,255,255,0.3);",
                      p(class = "mb-1", icon("clock"), " Disponibilidad inmediata"),
                      p(class = "mb-0", icon("location-dot"), " Lima, Perú")
                  )
              ),
              div(class = "col-md-6 text-center",
                  # IMAGEN DAYSIE VERSIÓN 2 (foto completa)
                  img(src = "daysi-version-2.png", class = "img-fluid img-hero"),
                  div(style = "background: rgba(255,255,255,0.95); color: #1e3a5f; padding: 1rem; border-radius: 10px; margin-top: -50px; position: relative; max-width: 80%; margin-left: auto; margin-right: auto;",
                      h4(class = "mb-0", "Dra. Daysi Luján Huamán"),
                      p(class = "mb-0", "Especialista en Familia Reg. 37437")
                  )
              )
          )
      )
  ),
  
  # Sección de Servicios
  div(class = "container my-5", id = "servicios",
      h2(class = "text-center section-title", "Áreas de Práctica"),
      p(class = "text-center text-muted mb-5", "Soluciones legales integrales para proteger sus derechos y los de su familia"),
      
      div(class = "row g-4",
          # Servicio 1: Alimentos
          div(class = "col-md-4",
              div(class = "card service-card p-4 text-center",
                  div(class = "icon-box mx-auto", icon("child")),
                  h4("Alimentos"),
                  p("Demandas de alimentos, aumentos, disminuciones y exoneraciones. Defensa del derecho a la alimentación con enfoque en el interés superior del menor.")
              )
          ),
          # Servicio 2: Tenencia
          div(class = "col-md-4",
              div(class = "card service-card p-4 text-center",
                  div(class = "icon-box mx-auto", icon("house-user")),
                  h4("Tenencia"),
                  p("Establecimiento, modificación y cese de la tenencia. Protección del bienestar físico y emocional de los menores en casos de separación.")
              )
          ),
          # Servicio 3: Régimen de Visitas
          div(class = "col-md-4",
              div(class = "card service-card p-4 text-center",
                  div(class = "icon-box mx-auto", icon("handshake")),
                  h4("Régimen de Visitas"),
                  p("Establecimiento de visitas, modalidades y restricciones. Conciliación para mantener el vínculo paterno-filial de manera saludable.")
              )
          ),
          # Servicio 4: Divorcio
          div(class = "col-md-4",
              div(class = "card service-card p-4 text-center",
                  div(class = "icon-box mx-auto", icon("heart-crack")),
                  h4("Divorcio"),
                  p("Divorcios de mutuo acuerdo (administrativos) y contenciosos (judiciales). Asesoría en liquidación de sociedad conyugal y partición de bienes.")
              )
          ),
          # Servicio 5: Impugnación de Paternidad
          div(class = "col-md-4",
              div(class = "card service-card p-4 text-center",
                  div(class = "icon-box mx-auto", icon("dna")),
                  h4("Impugnación de Paternidad"),
                  p("Acciones de impugnación de paternidad materna y paterna. Establecimiento de filiación extramatrimonial y rectificación de partidas.")
              )
          ),
          # Servicio 6: Sucesión Intestada
          div(class = "col-md-4",
              div(class = "card service-card p-4 text-center",
                  div(class = "icon-box mx-auto", icon("scroll")),
                  h4("Sucesión Intestada"),
                  p("Declaración de herederos, partición de bienes herenciales y asesoría en testamentos. Regularización de inmuebles en sucesiones.")
              )
          ),
          # Servicio 7: Audiencias
          div(class = "col-md-4 offset-md-4",
              div(class = "card service-card p-4 text-center border-2 border-primary",
                  div(class = "icon-box mx-auto", style = "background: #d4af37;", icon("gavel")),
                  h4("Audiencias Judiciales"),
                  p("Representación profesional en audiencias de conciliación, preparatorias, únicas y juicios orales. Estrategia legal para resultados favorables.")
              )
          )
      )
  ),
  
  # Sección Sobre Mí con imagen close-up (versión 3)
  div(class = "bg-light py-5", id = "sobre-mi",
      div(class = "container",
          div(class = "row align-items-center",
              div(class = "col-md-4 text-center mb-4",
                  # IMAGEN DAYSIE VERSIÓN 3 (rostro/close up)
                  img(src = "daysi-version-3.png", class = "img-about img-fluid")
              ),
              div(class = "col-md-8",
                  h2(class = "section-title", "Sobre la Dra. Daysi Luján Huamán"),
                  p(class = "lead", "Conciliadora Extrajudicial y Abogada especializada en Derecho de Familia con amplia experiencia en resolución de conflictos."),
                  
                  div(class = "row mt-4",
                      div(class = "col-md-6",
                          div(class = "d-flex align-items-start mb-3",
                              div(style = "color: #d4af37; font-size: 1.5rem; margin-right: 1rem;", icon("certificate")),
                              div(
                                h5("Registros Profesionales"),
                                p(class = "mb-0", "Conciliadora Reg. N° 88026"),
                                p(class = "mb-0", "Especialista Familia Reg. 37437")
                              )
                          )
                      ),
                      div(class = "col-md-6",
                          div(class = "d-flex align-items-start mb-3",
                              div(style = "color: #d4af37; font-size: 1.5rem; margin-right: 1rem;", icon("scale-balanced")),
                              div(
                                h5("Áreas de Práctica"),
                                p(class = "mb-0", "Derecho Familiar, Civil, Penal y Laboral"),
                                p(class = "mb-0", "Centro de Conciliación 'S&S'")
                              )
                          )
                      )
                  ),
                  
                  div(class = "alert alert-primary mt-3", role = "alert",
                      icon("clock"), strong(" Atención 24 Horas: "), 
                      "Disponible para emergencias legales y consultas urgentes vía WhatsApp o llamada telefónica."),
                  
                  # Imagen del banner original como referencia adicional
                  div(class = "mt-3 text-center",
                      p(class = "text-muted small", "Referencia profesional:"),
                      img(src = "image.png", style = "max-width: 100%; max-height: 150px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1);")
                  )
              )
          )
      )
  ),
  
  # Sección de Contacto
  div(class = "container my-5", id = "contacto",
      h2(class = "text-center section-title", "Contacto Directo"),
      p(class = "text-center mb-5", "Consulta inicial sin compromiso. Respuesta en menos de 1 hora."),
      
      div(class = "row g-4",
          div(class = "col-md-4",
              div(class = "card h-100 text-center p-4 border-primary",
                  icon("phone", class = "fa-3x text-primary mb-3"),
                  h4("Teléfono Principal"),
                  h3(class = "text-primary", "989 403 207"),
                  p(class = "text-muted", "Disponible 24/7"),
                  actionButton("llamar_ahora", "Llamar Ahora", class = "btn btn-outline-primary")
              )
          ),
          div(class = "col-md-4",
              div(class = "card h-100 text-center p-4 border-success",
                  icon("whatsapp", class = "fa-3x text-success mb-3"),
                  h4("WhatsApp"),
                  h5(class = "text-success", "989 403 207"),
                  p(class = "text-muted", "Consultas por chat"),
                  actionButton("whats_chat", "Iniciar Chat", class = "btn btn-success")
              )
          ),
          div(class = "col-md-4",
              div(class = "card h-100 text-center p-4 border-info",
                  icon("envelope", class = "fa-3x text-info mb-3"),
                  h4("Email"),
                  p("lujanhuaman@gmail.com"),
                  p(class = "text-muted", "Para documentación formal"),
                  actionButton("send_email", "Enviar Correo", class = "btn btn-outline-info")
              )
          )
      ),
      
      # Formulario de contacto
      div(class = "card mt-5 shadow",
          div(class = "card-header bg-primary text-white",
              h4(class = "mb-0", icon("paper-plane"), " Solicitar Asesoría")
          ),
          div(class = "card-body",
              div(class = "row",
                  div(class = "col-md-6",
                      textInput("nombre", "Nombre completo", placeholder = "Ingrese su nombre"),
                      selectInput("servicio", "Tipo de consulta", 
                                  choices = c("Alimentos", "Tenencia", "Régimen de Visitas", 
                                              "Divorcio", "Impugnación de Paternidad", 
                                              "Sucesión Intestada", "Otras consultas")),
                      textInput("telefono", "Teléfono de contacto", placeholder = "989 403 207")
                  ),
                  div(class = "col-md-6",
                      textAreaInput("mensaje", "Describa su caso", rows = 4, 
                                    placeholder = "Explique brevemente su situación legal..."),
                      actionButton("enviar_form", "Enviar Consulta", 
                                   class = "btn btn-primary w-100 mt-2", icon = icon("paper-plane"))
                  )
              )
          )
      )
  ),
  
  # Footer corregido con tags$footer
  tags$footer(class = "bg-dark text-white py-4 mt-5",
              div(class = "container",
                  div(class = "row",
                      div(class = "col-md-6",
                          h5("Dra. Daysi Luján Huamán"),
                          p("Conciliadora Extrajudicial - Especialista en Derecho de Familia"),
                          p(class = "small", "Registros: 88026 | Especialidad Familia: 37437"),
                          p(class = "small", "Centro de Conciliación 'S&S' - Rapidez y Eficaz")
                      ),
                      div(class = "col-md-6 text-end",
                          h5("Atención Inmediata"),
                          p(icon("phone"), " 989 403 207"),
                          p(icon("clock"), " Servicio 24 Horas"),
                          p(icon("location-dot"), " Lima, Perú")
                      )
                  ),
                  hr(style = "border-color: #d4af37;"),
                  div(class = "text-center",
                      p(class = "mb-0", "© 2026 Dra. Daysi Luján H. Todos los derechos reservados.")
                  )
              )
  ),
  
  # Botón flotante de WhatsApp
  a(href = "https://wa.me/51989403207?text=Hola%20Dra.%20Daysi,%20necesito%20asesoría%20legal%20urgente", 
    target = "_blank",
    class = "whatsapp-float",
    icon("whatsapp"))
)

server <- function(input, output, session) {
  
  # Navegación suave para los botones
  observeEvent(input$btn_whatsapp, {
    browseURL("https://wa.me/51989403207?text=Hola%20Dra.%20Daysi,%20necesito%20asesoría%20legal")
  })
  
  observeEvent(input$btn_llamar, {
    browseURL("tel:+51989403207")
  })
  
  observeEvent(input$llamar_ahora, {
    browseURL("tel:+51989403207")
  })
  
  observeEvent(input$whats_chat, {
    browseURL("https://wa.me/51989403207?text=Hola%20Dra.%20Daysi,%20quisiera%20consultar%20sobre%20un%20caso")
  })
  
  observeEvent(input$send_email, {
    browseURL("mailto:lujanhuaman2023@gmal.com")
  })
  
  observeEvent(input$enviar_form, {
    showModal(modalDialog(
      title = "Consulta Enviada",
      "Gracias por contactar a la Dra. Daysi Luján. En breve nos comunicaremos con usted al número proporcionado para coordinar una cita.",
      easyClose = TRUE,
      footer = modalButton("Cerrar")
    ))
    message("Nueva consulta de: ", input$nombre, " - Servicio: ", input$servicio)
  })
  
}

shinyApp(ui, server)

