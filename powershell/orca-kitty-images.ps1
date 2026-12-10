# Orca: su terminal dibuja imagenes kitty (con placeholders Unicode), pero se anuncia como
# TERM_PROGRAM=Orca y Hermes no lo reconoce. KITTY_WINDOW_ID hace que Hermes use imagenes
# nitidas (mascota e imagenes en linea) en vez de medios bloques. Solo dentro de Orca.
if ($env:TERM_PROGRAM -eq 'Orca' -and -not $env:KITTY_WINDOW_ID) { $env:KITTY_WINDOW_ID = '1' }
