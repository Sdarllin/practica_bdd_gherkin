# language: es
Característica: Agendar una cita médica en SaludYa
  Como paciente registrado
  Quiero reservar una cita con un especialista disponible
  Para recibir atención médica en la fecha y hora elegidas

  Antecedentes:
    Dado que el paciente "Ana Pérez" ha iniciado sesión en SaludYa
    Y existe la doctora "Dra. Laura Gómez" de "Medicina General" con disponibilidad el "2026-12-10" a las "10:00"

  Escenario 1: Agendar cita exitosamente en un horario disponible
    Cuando selecciona la especialidad "Medicina General"
    Y elige a la "Dra. Laura Gómez" para el "2026-12-10" a las "10:00"
    Y confirma la reserva de la cita
    Entonces el sistema muestra la confirmación de la cita para el "2026-12-10" a las "10:00"
    Y el horario de las "10:00" deja de estar disponible para otros pacientes

  Escenario 2: Agendar cita incluyendo motivo de consulta y seguro médico
    Cuando selecciona la especialidad "Medicina General"
    Y elige a la "Dra. Laura Gómez" para el "2026-12-10" a las "10:00"
    Y ingresa el motivo "Chequeo general anual" y el seguro "ARS Humano"
    Y confirma la reserva de la cita
    Entonces la cita queda registrada con el motivo "Chequeo general anual"
    Y se asocia el seguro "ARS Humano" al resumen de la reserva

  Escenario 3: Error al intentar reservar un horario que acaba de ocuparse
    Dado que otro paciente reservó el turno de las "10:00" con la "Dra. Laura Gómez" el "2026-12-10"
    Cuando "Ana Pérez" intenta confirmar la cita para el "2026-12-10" a las "10:00"
    Entonces el sistema rechaza la reserva
    Y muestra el mensaje de error "El horario seleccionado ya no está disponible"

  Escenario 4: Error al confirmar sin seleccionar fecha u hora
    Cuando selecciona la especialidad "Medicina General" y a la "Dra. Laura Gómez"
    Y omite elegir la fecha o la hora de la consulta
    Y pulsa el botón de confirmar cita
    Entonces el sistema impide el envío del formulario
    Y muestra el mensaje "Debes seleccionar una fecha y una hora válida"

  Escenario 5: Error al intentar agendar una cita en una fecha pasada
    Cuando intenta agendar una cita con la "Dra. Laura Gómez" para el "2024-01-15" a las "10:00"
    Entonces el sistema bloquea la selección o el envío de la reserva
    Y muestra el mensaje "No es posible agendar citas en fechas pasadas"

  Escenario 6: Error de conexión o servicio no disponible al confirmar
    Dado que el servicio de agendamiento de citas no responde o devuelve error 503
    Cuando "Ana Pérez" confirma la reserva para el "2026-12-10" a las "10:00"
    Entonces el sistema muestra el mensaje "No se pudo completar la reserva en este momento. Intenta nuevamente"
    Y conserva los datos seleccionados para que el paciente no tenga que reingresarlos