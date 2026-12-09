// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Tennis Match';

  @override
  String get loginSubtitle => 'Registra cada partido. Mejora cada día.';

  @override
  String get featureMatchByLevel => 'Encuentra jugadores de tu nivel';

  @override
  String get featureAvailability => 'Juega según tu disponibilidad';

  @override
  String get featureChat => 'Chatea y coordina con tus oponentes';

  @override
  String get loginTitle => 'Inicio de sesión';

  @override
  String get signInWithGoogle => 'Iniciar sesión con Google';

  @override
  String get signInWithApple => 'Iniciar sesión con Apple';

  @override
  String get userProfileNotFound => 'Perfil de usuario no encontrado';

  @override
  String get signOutConfirmation =>
      '¿Estás seguro de que quieres cerrar sesión?';

  @override
  String get findPlayers => 'Buscar jugadores';

  @override
  String get myMatches => 'Mis Partidos Agendados';

  @override
  String get matchHistory => 'Historial';

  @override
  String get myStats => 'Mis estadísticas';

  @override
  String get incomingRequests => 'Solicitudes recibidas';

  @override
  String get outgoingRequests => 'Solicitudes enviadas';

  @override
  String get matchRequestsTile => 'Solicitudes de partido';

  @override
  String get matchRequestsIncomingTab => 'Recibidas';

  @override
  String get matchRequestsOutgoingTab => 'Enviadas';

  @override
  String get logMatchTile => 'Registrar partido';

  @override
  String get logMatchChooserTitle => '¿Qué tipo de partido?';

  @override
  String get myActivityTile => 'Mi Actividad';

  @override
  String get myActivityChooserTitle => '¿Qué te gustaría ver?';

  @override
  String get myProfile => 'Mi perfil';

  @override
  String get sendFeedback => 'Enviar comentarios';

  @override
  String get aboutApp => 'Acerca de la app';

  @override
  String aboutVersionLabel(String version, String buildNumber) {
    return 'Versión $version ($buildNumber)';
  }

  @override
  String get rateUsOnGooglePlay => 'Califícanos en Google Play';

  @override
  String get rateUsOnAppStore => 'Califícanos en el App Store';

  @override
  String get loggedOutSuccessfully => 'Sesión cerrada correctamente';

  @override
  String get loginDisclaimer => 'Nunca publicaremos nada sin tu permiso.';

  @override
  String get selectLevel => 'Selecciona nivel';

  @override
  String get mon => 'Lun';

  @override
  String get tue => 'Mar';

  @override
  String get wed => 'Mié';

  @override
  String get thu => 'Jue';

  @override
  String get fri => 'Vie';

  @override
  String get sat => 'Sáb';

  @override
  String get sun => 'Dom';

  @override
  String get monFull => 'Lunes';

  @override
  String get tueFull => 'Martes';

  @override
  String get wedFull => 'Miércoles';

  @override
  String get thuFull => 'Jueves';

  @override
  String get friFull => 'Viernes';

  @override
  String get satFull => 'Sábado';

  @override
  String get sunFull => 'Domingo';

  @override
  String get levelBeginner => 'Principiante';

  @override
  String get levelIntermediate => 'Intermedio';

  @override
  String get levelAdvanced => 'Avanzado';

  @override
  String get statusPending => 'Pendiente';

  @override
  String get statusConfirmed => 'Confirmado';

  @override
  String get statusCompleted => 'Completado';

  @override
  String get statusCancelled => 'Cancelado';

  @override
  String get age => 'Edad';

  @override
  String get accept => 'Aceptar';

  @override
  String get reject => 'Rechazar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get discardMatchTitle => '¿Descartar este partido?';

  @override
  String get discardMatchMessage =>
      'El marcador y los detalles que ingresaste aún no se han guardado. Si regresas ahora, se perderán.';

  @override
  String get discardButton => 'Descartar';

  @override
  String get loading => 'Cargando...';

  @override
  String get processing => 'Procesando...';

  @override
  String get waitingForResponse => 'Esperando respuesta';

  @override
  String get requestMatch => 'Solicitar partido';

  @override
  String get cancelRequest => 'Cancelar solicitud';

  @override
  String get requestSent => 'Solicitud enviada 🎾';

  @override
  String get requestAlreadySent => 'Solicitud ya enviada';

  @override
  String get playAgain => 'Jugar de nuevo';

  @override
  String get recentOpponents => 'Rivales recientes';

  @override
  String get achievementsTitle => 'Logros';

  @override
  String achievementsUnlockedCount(int unlocked, int total) {
    return '$unlocked de $total desbloqueados';
  }

  @override
  String get badgeGroupPlaying => 'Jugando';

  @override
  String get badgeGroupSocial => 'Social';

  @override
  String get badgeGroupPerformance => 'Rendimiento';

  @override
  String get badgeGroupReputation => 'Reputación';

  @override
  String get badgeFirstMatchTitle => 'Primer partido';

  @override
  String get badgeFirstMatchDesc => 'Juega y registra tu primer partido.';

  @override
  String badgeMatchesTitle(int n) {
    return '$n partidos jugados';
  }

  @override
  String badgeMatchesDesc(int n) {
    return 'Juega $n partidos.';
  }

  @override
  String badgeWeekStreakTitle(int n) {
    return 'Racha de $n semanas';
  }

  @override
  String badgeWeekStreakDesc(int n) {
    return 'Juega al menos un partido durante $n semanas seguidas.';
  }

  @override
  String badgeOpponentsTitle(int n) {
    return '$n rivales distintos';
  }

  @override
  String badgeOpponentsDesc(int n) {
    return 'Juega contra $n jugadores distintos.';
  }

  @override
  String get badgeRivalryTitle => 'Rivalidad';

  @override
  String badgeRivalryDesc(int n) {
    return 'Juega $n partidos contra el mismo jugador.';
  }

  @override
  String get badgeFirstRatingTitle => 'Juego limpio';

  @override
  String get badgeFirstRatingDesc =>
      'Califica a un rival después de un partido.';

  @override
  String get badgeFirstWinTitle => 'Primera victoria';

  @override
  String get badgeFirstWinDesc => 'Gana tu primer partido.';

  @override
  String badgeWinStreakTitle(int n) {
    return '$n victorias seguidas';
  }

  @override
  String badgeWinStreakDesc(int n) {
    return 'Gana $n partidos seguidos.';
  }

  @override
  String get badgeBagelTitle => 'Rosca';

  @override
  String get badgeBagelDesc => 'Gana un set 6-0.';

  @override
  String get badgeTiebreakTitle => 'Sangre fría';

  @override
  String get badgeTiebreakDesc => 'Gana un set en el tiebreak.';

  @override
  String get badgeGiantTitle => 'Matagigantes';

  @override
  String get badgeGiantDesc =>
      'Vence a un jugador con una puntuación de ranking muy superior a la tuya.';

  @override
  String get badgeReputationTitle => 'Gran deportista';

  @override
  String get badgeReputationDesc =>
      'Mantén una calificación promedio de 4.5 o más con al menos 5 calificaciones.';

  @override
  String weekStreakChip(int weeks) {
    return 'Racha semanal: $weeks';
  }

  @override
  String get weekStreakStart => 'Juega esta semana para iniciar una racha';

  @override
  String get weekStreakKeepAlive => 'Juega esta semana para mantener tu racha';

  @override
  String monthGoalProgress(int done, int goal) {
    return '$done/$goal este mes';
  }

  @override
  String bestWeekStreak(int n) {
    return 'Mejor racha: $n';
  }

  @override
  String get achievementUnlockedTitle => '¡Logro desbloqueado!';

  @override
  String get achievementNice => '¡Genial!';

  @override
  String get achievementViewAll => 'Ver todos los logros';

  @override
  String recapTitle(String month) {
    return 'Tu $month en el tenis';
  }

  @override
  String recapHomeCardTitle(String month) {
    return 'Tu resumen de $month está listo';
  }

  @override
  String get recapHomeCardSubtitle => 'Toca para ver tu mes en el tenis';

  @override
  String recapNudgeTitle(String month) {
    return 'Sin partidos en $month';
  }

  @override
  String recapNudgeBody(String nextMonth) {
    return 'Busca un jugador y empieza $nextMonth en la cancha.';
  }

  @override
  String get recapNudgeButton => 'Buscar jugadores';

  @override
  String recapVsPrevious(String diff) {
    return '$diff vs mes anterior';
  }

  @override
  String get recapSameAsPrevious => 'Igual que el mes anterior';

  @override
  String recapRecord(int wins, int losses, int ties) {
    return '${wins}G - ${losses}P - ${ties}E';
  }

  @override
  String get recapTimeOnCourt => 'Tiempo en la cancha';

  @override
  String recapHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String recapNewOpponents(int n) {
    return '$n nuevos para ti';
  }

  @override
  String recapTopOpponent(String name, int n) {
    return 'Más jugado: $name ($n)';
  }

  @override
  String get recapHighlightTitle => 'Lo mejor del mes';

  @override
  String get recapHighlightBagel => '¡Ganaste un set 6-0!';

  @override
  String get recapHighlightTiebreak => 'Ganaste un set en el tiebreak';

  @override
  String recapHighlightBigWin(String score) {
    return 'Mayor victoria: $score';
  }

  @override
  String get recapHighlightNone => 'Cada partido cuenta. ¡Sigue jugando!';

  @override
  String get recapCourtTitle => 'Tu cancha favorita';

  @override
  String recapCourtCount(int n) {
    return '$n partidos ahí';
  }

  @override
  String get recapStreakTitle => 'Constancia';

  @override
  String recapBadgesCount(int n) {
    return '$n logros desbloqueados';
  }

  @override
  String get recapShare => 'Compartir';

  @override
  String recapShareText(String link) {
    return 'Mi mes en el tenis, con Tennis Match: $link';
  }

  @override
  String get recapSeeLastMonth => 'Resumen del mes pasado';

  @override
  String get recapShareFailed => 'No se pudo compartir la imagen';

  @override
  String get linkPlayerSearch => 'Buscar jugador registrado';

  @override
  String get linkPlayerHint => 'Buscar por nombre';

  @override
  String get linkPlayerNoResults => 'No se encontraron jugadores';

  @override
  String get linkPlayerRemove => 'Desvincular jugador';

  @override
  String get linkPlayersHint =>
      'Tip: vincula jugadores registrados para que el partido también aparezca en su historial.';

  @override
  String get doublesNotMe => 'Este no era yo';

  @override
  String get doublesNotMeTitle => '¿Quitarte de este partido?';

  @override
  String get doublesNotMeBody =>
      'Desaparecerá de tu historial y estadísticas. Los demás jugadores lo conservan.';

  @override
  String get doublesNotMeDone => 'Te quitaste de este partido';

  @override
  String get deleteLinkedDoublesWarning =>
      'Este partido también está en el historial de los jugadores que vinculaste. Al eliminarlo se borra para todos.';

  @override
  String get rematchIncomingPending =>
      'Este jugador ya te envió una solicitud. Revisa Solicitudes de partido para responder.';

  @override
  String get rematchAlreadyScheduled =>
      'Ya tienes un partido agendado con este jugador.';

  @override
  String get matchRequestAccepted => 'Solicitud de partido aceptada';

  @override
  String get matchRequestRejected => 'Solicitud de partido rechazada';

  @override
  String get requestRejected => 'Solicitud rechazada';

  @override
  String get matchAccepted => 'Partido aceptado';

  @override
  String get matchCancelled => 'Partido cancelado';

  @override
  String get availabilityHint =>
      'Selecciona los días en los que estás disponible para jugar';

  @override
  String get selectCountry => 'Seleccionar país';

  @override
  String get noIncomingRequests => 'No tienes solicitudes recibidas';

  @override
  String get noOutgoingRequests => 'No tienes solicitudes enviadas';

  @override
  String get noPlayersAvailable => 'No hay jugadores disponibles';

  @override
  String get searchPlayerHint => 'Buscar jugador por nombre';

  @override
  String get noSearchResultsTitle => 'No se encontraron jugadores';

  @override
  String get noSearchResultsSubtitle => 'Intenta con otro nombre';

  @override
  String get noMatchesFound => 'No se encontraron partidos';

  @override
  String get noActiveMatches => 'No hay partidos activos';

  @override
  String get noMessagesYet => 'Aún no hay mensajes 👋';

  @override
  String get noMatchHistory => 'Aún no tienes historial';

  @override
  String get playerProfile => 'Perfil del jugador';

  @override
  String get level => 'Nivel';

  @override
  String get birthDate => 'Fecha de nacimiento';

  @override
  String get yourTennisLevel => 'Tu nivel de tenis';

  @override
  String get availability => 'Disponibilidad';

  @override
  String get noAvailability => 'Sin disponibilidad';

  @override
  String get availablePlayers => 'Jugadores disponibles';

  @override
  String get notLoggedIn => 'No has iniciado sesión';

  @override
  String get loginToFindPlayers => 'Inicia sesión para encontrar jugadores';

  @override
  String get failedToLoadProfile => 'Error al cargar tu perfil';

  @override
  String get failedToLoadPlayers => 'Error al cargar jugadores';

  @override
  String get failedToLoadUser => 'Error al cargar usuario';

  @override
  String get failedToLoadOutgoing => 'Error al cargar solicitudes salientes';

  @override
  String get incomingRequestsSubtitle =>
      'Las solicitudes que recibas aparecerán aquí.';

  @override
  String get outgoingRequestsSubtitle =>
      'Las solicitudes que envíe aparecerán aquí';

  @override
  String get setYourLevel => 'Configura tu nivel de tenis';

  @override
  String get setLevelToFindPlayers => 'Regresa y selecciona tu nivel';

  @override
  String get tryChangingAvailability =>
      'Intenta cambiar tu disponibilidad o vuelve más tarde';

  @override
  String get setAvailabilityToFindPlayers =>
      'Configura tu disponibilidad para encontrar jugadores';

  @override
  String get playMatchesToSeeHistory =>
      'Juega algunos partidos para verlos aquí 🎾';

  @override
  String get requested => 'Solicitado';

  @override
  String get sentYouRequestBadge => 'Te envió una solicitud';

  @override
  String get tapToRespond => 'Toca para responder';

  @override
  String get invalidUserData => 'Datos inválidos';

  @override
  String get availableLabel => 'Disponible';

  @override
  String get unknown => 'Desconocido';

  @override
  String get notSet => 'No definido';

  @override
  String get result => 'Resultado';

  @override
  String get dateLabel => 'Fecha';

  @override
  String get headToHead => 'Cara a cara';

  @override
  String get errorPrefix => 'Error';

  @override
  String get wantsToPlayMatch => 'Quiere jugar un partido';

  @override
  String get notificationsTooltip => 'Notificaciones';

  @override
  String get noNewNotifications => 'No hay notificaciones nuevas';

  @override
  String notificationIncomingRequest(Object name) {
    return '$name quiere jugar un partido';
  }

  @override
  String notificationDoublesLinked(Object name) {
    return '$name te agregó a un partido de dobles';
  }

  @override
  String get addProfilePhoto => 'Agrega una foto de perfil';

  @override
  String get profilePhotoHint =>
      'Los jugadores aceptan más solicitudes de personas a quienes pueden ver.';

  @override
  String get photoReminderTitle => 'Agrega tu foto de perfil';

  @override
  String get photoReminderBody =>
      'Es más probable que acepten tu solicitud si pueden ver tu cara.';

  @override
  String get photoReminderAdd => 'Agregar foto';

  @override
  String get photoReminderLater => 'Más tarde';

  @override
  String get photoReminderHasPhoto => 'Mi foto actual está bien';

  @override
  String get staleDidYouPlay => '¿Jugaste este partido?';

  @override
  String get staleLogResult => 'Registrar resultado';

  @override
  String get staleCancelMatch => 'Cancelar partido';

  @override
  String staleAutoCancelNotice(Object name) {
    return 'Tu partido con $name se canceló por inactividad';
  }

  @override
  String get profileCardSetAvailability =>
      'Toca para definir tu disponibilidad';

  @override
  String get profileCardTipTitle => 'Edita tu nivel y disponibilidad';

  @override
  String get profileCardTipBody =>
      'Toca tu tarjeta de perfil cuando quieras para cambiar tu nivel o los días en que puedes jugar.';

  @override
  String get profileCardTipGotIt => 'Entendido';

  @override
  String notificationRequestAccepted(Object name) {
    return '$name aceptó tu solicitud de partido';
  }

  @override
  String notificationRequestRejected(Object name) {
    return '$name rechazó tu solicitud de partido';
  }

  @override
  String get unmatchConfirmation =>
      '¿Seguro que quieres eliminar la coincidencia? Esto cerrará el chat.';

  @override
  String get unmatchTitle => '¿Eliminar emparejamiento?';

  @override
  String get unmatch => 'Eliminar';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get myMatchesTitle => 'Mis Partidos Agendados';

  @override
  String get failedToLoadMatches => 'Error al cargar partidos';

  @override
  String get refreshOrTryLater => 'Intenta actualizar o vuelve más tarde';

  @override
  String get startByFindingPlayer => 'Empieza buscando un jugador 🎾';

  @override
  String get failedToLoadOpponent => 'Error al cargar oponente';

  @override
  String get matchActive => 'Partido activo';

  @override
  String get matchDetailsTitle => 'Detalles del partido';

  @override
  String get statusLabel => 'Estado';

  @override
  String get createdAtLabel => 'Creado el';

  @override
  String get openChat => 'Abrir chat';

  @override
  String get addMatchResult => 'Agregar resultado';

  @override
  String get matchResult => 'Resultado del partido';

  @override
  String get locationLabel => 'Cancha de tenis';

  @override
  String get durationLabel => 'Duración';

  @override
  String get minutesShort => 'min';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get typeMessage => 'Escribe un mensaje...';

  @override
  String isTyping(Object name) {
    return '$name está escribiendo...';
  }

  @override
  String get addMatchResultTitle => 'Agregar resultado';

  @override
  String get useOfficialScoring => 'Usar puntuación oficial';

  @override
  String get sets => 'Resultado del partido';

  @override
  String get addSet => '+ Agregar set';

  @override
  String get selectMatchDate => 'Seleccionar fecha';

  @override
  String matchDateLabel(Object date) {
    return 'Fecha del partido: $date';
  }

  @override
  String get durationMinutes => 'Duración (minutos)';

  @override
  String get location => 'Cancha de tenis';

  @override
  String get locationHint => 'ej. Club Los Cerezos';

  @override
  String get saveResult => 'Guardar resultado';

  @override
  String get profileUpdatedSuccessfully => 'Perfil actualizado exitosamente';

  @override
  String get setScoresZeroError => 'Los puntajes no pueden ser ambos cero.';

  @override
  String get invalidSetScore => 'Puntuación inválida.';

  @override
  String get addAtLeastOneSet => 'Agrega al menos un set.';

  @override
  String get mustHaveWinner => 'Debe haber un ganador.';

  @override
  String get enterDuration => 'Ingresa la duración';

  @override
  String get enterLocation => 'Ingresa la ubicación';

  @override
  String get selectDateError => 'Selecciona la fecha';

  @override
  String get matchCompleted => 'Partido completado 🎾';

  @override
  String get playerStatisticsTitle => 'Estadísticas del jugador';

  @override
  String get noStatsYet => 'Aún no tienes estadísticas';

  @override
  String get playFirstMatchStats =>
      'Juega tu primer partido para ver tus estadísticas 🎾';

  @override
  String get matchesPlayed => 'Partidos jugados';

  @override
  String get wins => 'Victorias';

  @override
  String get losses => 'Derrotas';

  @override
  String get winRate => 'Victorias';

  @override
  String get totalSetsWon => 'Sets ganados';

  @override
  String get totalSetsLost => 'Sets perdidos';

  @override
  String get totalTiebreaksWon => 'Tiebreaks ganados';

  @override
  String get totalTiebreaksLost => 'Tiebreaks perdidos';

  @override
  String get averageMatchDuration => 'Tiempo promedio por partido';

  @override
  String get failedToLoadStats => 'Error al cargar estadísticas';

  @override
  String get failedToOpenFeedbackForm =>
      'No se pudo abrir el formulario de comentarios';

  @override
  String get failedToSaveResult => 'Error al salvar el resultado';

  @override
  String get matchDeleted => 'Partido eliminado correctamente';

  @override
  String get matchNoLongerAvailable => 'El partido ya no está disponible.';

  @override
  String get somethingWentWrong => 'Algo salió mal';

  @override
  String get opponentAcceptedDeletion =>
      'Tu oponente aceptó la solicitud de eliminación.';

  @override
  String get opponentRejectedDeletion =>
      'Tu oponente rechazó la solicitud de eliminación.';

  @override
  String get youAcceptedDeletion => 'Aceptaste la solicitud de eliminación';

  @override
  String get youRejectedDeletion => 'Rechazaste la solicitud de eliminación';

  @override
  String get ok => 'Aceptar';

  @override
  String get win => 'GANADO';

  @override
  String get loss => 'PERDIDO';

  @override
  String get deleteMatch => 'Eliminar partido';

  @override
  String get deleteMatchQuestion => '¿Eliminar partido?';

  @override
  String get deleteMatchConfirmation =>
      'Esto enviará una solicitud de eliminación.';

  @override
  String get confirm => 'Confirmar';

  @override
  String get waitingOpponentApproval => 'Esperando aprobación del oponente...';

  @override
  String get opponentRequestedDeletion =>
      'El oponente solicitó eliminar el partido';

  @override
  String get deletionAccepted => 'Solicitud de eliminación aceptada';

  @override
  String get deletionRejected => 'Solicitud de eliminación rechazada';

  @override
  String get deletionAcceptedWaiting =>
      'Solicitud aceptada. Esperando confirmación del solicitante.';

  @override
  String setLabel(Object number) {
    return 'Set $number';
  }

  @override
  String tiebreakEntryLabel(Object number) {
    return 'Tie-break $number';
  }

  @override
  String get tiebreakOnlyScoring => 'Tie-breaks';

  @override
  String get tiebreakOnlyHint =>
      'Cada entrada es un solo tiebreak, no un set completo — elige esta opción si solo van a jugar tiebreaks rápidos en lugar de un partido completo.';

  @override
  String get shortSetScoring => 'Set corto';

  @override
  String get shortSetHint =>
      'Al mejor de 2 sets a 4 juegos, ganando por 2 — un tiebreak decide un set en 3-3 (se registra 4-3). Si los sets quedan 1-1, un súper tiebreak a 10 (ganando por 2) decide el partido.';

  @override
  String get superTiebreakLabel => 'Súper Tiebreak';

  @override
  String get officialSuperTiebreakOption => 'Decidir con un súper tiebreak';

  @override
  String get officialSuperTiebreakOptionHint =>
      'Si los sets quedan 1-1, jugar un súper tiebreak a 10 (ganando por 2) en lugar de un 3er set.';

  @override
  String matchResultSentence(Object winnerName, Object loserName) {
    return '$winnerName derrotó a $loserName';
  }

  @override
  String matchResultSentenceDoubles(Object winnerName, Object loserName) {
    return '$winnerName derrotaron a $loserName';
  }

  @override
  String get completeProfile => 'Completar perfil';

  @override
  String get selectBirthdate => 'Seleccionar fecha de nacimiento';

  @override
  String get city => 'Ciudad';

  @override
  String get cityOfResidence => 'Ciudad de residencia';

  @override
  String get countryOfResidence => 'País de residencia';

  @override
  String get cityHint => 'Empieza a escribir y elige tu ciudad';

  @override
  String cityUseAnyway(String city) {
    return 'Usar \"$city\" de todos modos';
  }

  @override
  String get country => 'País';

  @override
  String get requiredField => 'Este campo es obligatorio';

  @override
  String get selectAvailability => 'Selecciona tu disponibilidad';

  @override
  String get save => 'Guardar';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get logMatchCard => 'Registrar partido individual';

  @override
  String get logMatch => 'Registrar un partido';

  @override
  String get logMatchSubtitle => 'Guarda un partido contra cualquier oponente';

  @override
  String get guestOpponentName => 'Nombre del oponente';

  @override
  String get guestOpponentPhone => 'Número de WhatsApp del oponente (opcional)';

  @override
  String get guestMatchSaved => 'Partido guardado exitosamente 🎾';

  @override
  String get failedToSaveGuestMatch => 'Error al guardar el partido';

  @override
  String get shareViaWhatsApp => 'Compartir por WhatsApp';

  @override
  String get skipSharing => 'Omitir';

  @override
  String get shareMatchTitle => '¿Compartir resultado con tu oponente?';

  @override
  String get shareMatchSubtitle =>
      'Envía este resultado por WhatsApp e invita a tu oponente a unirse a Tennis Match';

  @override
  String get whatsappNotInstalled =>
      'WhatsApp no está instalado en este dispositivo';

  @override
  String get phoneNumberHint => 'ej. +57 300 123 4567';

  @override
  String get phoneNumberLabel => 'Número de teléfono (para vincular partidos)';

  @override
  String get phoneNumberSaved => 'Número guardado';

  @override
  String get guestOpponent => 'Invitado';

  @override
  String get claimedMatchesMerged =>
      'Tus partidos anteriores han sido vinculados a tu cuenta 🎾';

  @override
  String get yourPhoneNumber => 'Tu número de teléfono';

  @override
  String get phoneOptionalHint =>
      'Se usa para vincular partidos registrados por oponentes';

  @override
  String get invalidPhoneNumber =>
      'Ingresa un número válido con código de país';

  @override
  String get guestMatchBadge => 'INVITADO';

  @override
  String get vsLabel => 'vs';

  @override
  String get opponentLabel => 'Oponente';

  @override
  String whatsappMessageTemplate(
    Object opponentName,
    Object playerName,
    Object score,
    Object location,
    Object date,
    Object appLink,
  ) {
    return '¡Hola $opponentName! 🎾 Acabamos de jugar un partido de tenis y registré el resultado en Tennis Match:\n\n$playerName vs $opponentName\nMarcador: $score\nUbicación: $location\nFecha: $date\n\n¡Descarga Tennis Match para guardar tus estadísticas y llevar el registro de tus partidos!\n$appLink\n\n¡Hasta la próxima en la cancha! 🎾';
  }

  @override
  String get nameLabel => 'Tu nombre';

  @override
  String get deleteGuestMatchConfirmation =>
      '¿Estás seguro de que quieres eliminar este partido? Esta acción no se puede deshacer.';

  @override
  String get tiebreakLabel => 'Puntuación del tiebreak';

  @override
  String get tiebreakPointsLabel => 'Puntos';

  @override
  String get enterTiebreakScore =>
      'Por favor ingresa el marcador del tiebreak.';

  @override
  String get invalidTiebreakScore =>
      'Marcador de tiebreak inválido. El ganador debe llegar al menos a 7, ganar por 2.';

  @override
  String get invalidShortSetScore =>
      'Marcador de set corto inválido. El ganador debe llegar a 4 juegos, ganando por 2 (o 4-3 con tiebreak).';

  @override
  String get invalidSuperTiebreakScore =>
      'Marcador de súper tiebreak inválido. El ganador debe llegar al menos a 10 puntos, ganando por 2.';

  @override
  String get tiebreakWinnerMismatch =>
      'El ganador del tiebreak debe coincidir con el ganador del set.';

  @override
  String get logDoubles => 'Registrar partido de dobles';

  @override
  String get logDoublesMatch => 'Registrar partido de dobles';

  @override
  String get team1 => 'Tu equipo';

  @override
  String get team2 => 'Equipo rival';

  @override
  String get yourPartner => 'Nombre de tu compañero';

  @override
  String get opponent1 => 'Nombre del rival 1';

  @override
  String get opponent2 => 'Nombre del rival 2';

  @override
  String get singles => 'Individuales';

  @override
  String get doubles => 'Dobles';

  @override
  String get doublesMatchSaved => 'Partido de dobles guardado 🎾';

  @override
  String get failedToSaveDoublesMatch =>
      'Error al guardar el partido de dobles';

  @override
  String get team1Won => 'Tu equipo ganó';

  @override
  String get team2Won => 'El equipo rival ganó';

  @override
  String get winnerTeam => 'Ganador';

  @override
  String get doublesResult => 'Resultado de dobles';

  @override
  String get noDoublesHistory => 'Aún no tienes partidos de dobles';

  @override
  String get playDoublesToSeeHistory =>
      'Registra un partido de dobles para verlo aquí 🎾';

  @override
  String get noDoublesStats => 'Aún no tienes estadísticas de dobles';

  @override
  String get playFirstDoublesMatch =>
      'Registra tu primer partido de dobles para ver tus estadísticas 🎾';

  @override
  String get doublesMatchesPlayed => 'Dobles jugados';

  @override
  String get doublesWins => 'Victorias en dobles';

  @override
  String get doublesLosses => 'Derrotas en dobles';

  @override
  String get doublesWinRate => 'Porcentaje de victorias';

  @override
  String get doublesSetsWon => 'Sets ganados';

  @override
  String get doublesSetsLost => 'Sets perdidos';

  @override
  String get doublesTiebreaksWon => 'Tiebreaks ganados';

  @override
  String get doublesTiebreaksLost => 'Tiebreaks perdidos';

  @override
  String get doublesAvgDuration => 'Tiempo promedio por partido';

  @override
  String get statsResultsTitle => 'Resultados';

  @override
  String get statsSetsTitle => 'Sets';

  @override
  String get statsTiebreaksTitle => 'Tiebreaks';

  @override
  String get statsActivityTitle => 'Partidos jugados al mes';

  @override
  String get statsMatchesPerMonthSubtitle => 'Últimos 6 meses';

  @override
  String get currentStreakTitle => 'Racha actual';

  @override
  String winStreakLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count victorias',
      one: 'Racha de 1 victoria',
    );
    return '$_temp0';
  }

  @override
  String lossStreakLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count derrotas',
      one: 'Racha de 1 derrota',
    );
    return '$_temp0';
  }

  @override
  String get noActiveStreak => 'Sin racha activa';

  @override
  String get featureRecord => 'Registra partidos individuales y de dobles';

  @override
  String get allowTie => 'Permitir empate';

  @override
  String get tieMatchLabel => 'EMPATE';

  @override
  String get matchEndedAsTie => 'Este partido terminó en empate';

  @override
  String get tieTooltip =>
      'Marca esto si el partido terminó sin ganador (por ejemplo, se acabó el tiempo o cada jugador ganó los mismos sets)';

  @override
  String get ties => 'Empates';

  @override
  String get scheduleMatch => 'Programar partido';

  @override
  String get scheduleMatchDate => 'Programa una fecha para este partido';

  @override
  String get scheduledFor => 'Programado para';

  @override
  String get changeSchedule => 'Cambiar';

  @override
  String get cancelSchedule => 'Quitar';

  @override
  String get matchScheduledConfirm => '¡Partido programado!';

  @override
  String get matchReminderTitle => '🎾 Recordatorio de partido';

  @override
  String matchReminder24hBody(String opponent) {
    return '¡Tu partido con $opponent es mañana!';
  }

  @override
  String matchReminder1hBody(String opponent) {
    return '¡Tu partido con $opponent comienza en 1 hora!';
  }

  @override
  String get scheduleMaxDaysError =>
      'Solo puedes programar hasta 7 días adelante';

  @override
  String get schedulePastError =>
      'Por favor selecciona una fecha y hora futura';

  @override
  String get themeSelector => 'Tema';

  @override
  String get matchNotesLabel => 'Notas del partido';

  @override
  String get matchNotesHint =>
      'Agrega cualquier comentario adicional sobre este partido (opcional)';

  @override
  String get matchNotesSection => 'Notas';

  @override
  String get requestExpired => 'Solicitud expirada';

  @override
  String get requestExpiredTitle => '🎾 Solicitud de partido expirada';

  @override
  String requestExpiredBody(String opponent) {
    return 'Tu solicitud de partido a $opponent expiró después de 2 días';
  }

  @override
  String get themeDefault => 'Por defecto';

  @override
  String get themeHardCourt1 => 'Cancha dura 1';

  @override
  String get themeClay => 'Polvo de ladrillo';

  @override
  String get themeGrass => 'Césped';

  @override
  String get themeHardCourt2 => 'Cancha dura 2';

  @override
  String get filterTitle => 'Filtrar partidos';

  @override
  String get filterClear => 'Limpiar';

  @override
  String get filterApply => 'Aplicar filtros';

  @override
  String get filterByName => 'Por nombre del oponente';

  @override
  String get filterNameHint => 'Buscar oponente...';

  @override
  String get filterByResult => 'Por resultado';

  @override
  String get filterByType => 'Por tipo de partido';

  @override
  String get filterGuest => 'Invitado';

  @override
  String get filterByDate => 'Por fecha';

  @override
  String get filterThisMonth => 'Este mes';

  @override
  String get filterLast3Months => 'Últimos 3 meses';

  @override
  String get filterRegistered => 'Registrado';

  @override
  String get uploadingPhoto => 'Subiendo foto...';

  @override
  String get photoUpdated => '¡Foto de perfil actualizada!';

  @override
  String get photoUploadError => 'Error al subir la foto. Intenta de nuevo.';

  @override
  String get tapToChangePhoto => 'Toca para cambiar la foto';

  @override
  String get filterMyCity => 'Mi ciudad';

  @override
  String get filterAllCities => 'Todas las ciudades';

  @override
  String cityFilterHint(String city) {
    return 'Mostrando jugadores en $city';
  }

  @override
  String get noCitySet =>
      'Configura tu ciudad en tu perfil para filtrar por ubicación';

  @override
  String get termsAcceptText => 'He leído y acepto la ';

  @override
  String get privacyPolicyLink => 'Política de Privacidad';

  @override
  String get scoringModeLabel => 'Formato de puntuación';

  @override
  String get officialScoring => 'Oficial';

  @override
  String get proSetScoring => 'Pro-set (8 juegos)';

  @override
  String get openScoring => 'Libre';

  @override
  String get proSetHint =>
      'Set único a 8 juegos, tiebreak en 7-7. El partido termina después de este set.';

  @override
  String get invalidProSetScore =>
      'Puntuación de pro-set inválida. Debe llegar a 8 juegos (con 2 de diferencia) o usar tiebreak en 7-7.';

  @override
  String matchesPlayedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partidos jugados',
      one: '1 partido jugado',
      zero: 'Sin partidos registrados',
    );
    return '$_temp0';
  }

  @override
  String get completeRequiredFields =>
      'Por favor completa todos los campos obligatorios';

  @override
  String get matchScheduledWithReminders =>
      '¡Partido programado! 🎾 Se enviarán recordatorios 24h y 1h antes del partido.';

  @override
  String get remindersWillBeSent =>
      '🔔 Se enviarán recordatorios 24h y 1h antes del partido';

  @override
  String get safetyTipMessage =>
      '🎾 Consejo de seguridad: Si es la primera vez que te encuentras con este jugador, acuerda reunirte en la cancha de tenis — un lugar público y conocido.';

  @override
  String get rateOpponentButton => 'Calificar rival';

  @override
  String get rateOpponentDialogTitle => 'Califica este partido';

  @override
  String get opponentNoShowLabel => 'Este jugador no se presentó';

  @override
  String ratingSubmittedStars(Object stars) {
    return 'Calificaste este partido con $stars/5 ⭐';
  }

  @override
  String get ratingSubmittedNoShow =>
      'Reportaste una inasistencia en este partido';

  @override
  String ratingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count calificaciones',
      one: '1 calificación',
    );
    return '$_temp0';
  }

  @override
  String noShowsReported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inasistencias reportadas',
      one: '1 inasistencia reportada',
    );
    return '$_temp0';
  }

  @override
  String get eloRatingLabel => 'Puntuación de ranking';

  @override
  String get ratingLabel => 'Calificación';

  @override
  String get noShowsLabel => 'Inasistencias';

  @override
  String get notRatedYetBadge => 'Sin calificar';

  @override
  String get you => 'Tú';

  @override
  String get rankingTitle => 'Clasificación';

  @override
  String rankingCityHeader(String city) {
    return 'Clasificación en $city';
  }

  @override
  String get rankingNoCityTitle => 'Ninguna ciudad configurada';

  @override
  String get rankingNoCitySubtitle =>
      'Configura tu ciudad en tu perfil para ver tu clasificación local.';

  @override
  String rankingMatchesNeeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Juega $count partidos Oficial o Pro-Set más contra jugadores registrados en la app para aparecer en esta clasificación',
      one:
          'Juega 1 partido Oficial o Pro-Set más contra un jugador registrado en la app para aparecer en esta clasificación',
    );
    return '$_temp0';
  }

  @override
  String get rankingEmptyTitle => 'Todavía no hay clasificación';

  @override
  String get rankingEmptySubtitle =>
      'Nadie en esta ciudad ha jugado suficientes partidos calificados todavía. ¡Sé el primero!';

  @override
  String rankingPositionLabel(int position, String city) {
    return 'N.º$position en $city';
  }

  @override
  String get doublesShareMatchTitle => '¿Compartir el resultado con el grupo?';

  @override
  String get doublesShareMatchSubtitle =>
      'Envía este resultado por WhatsApp e invita a tus compañeros de dobles a unirse a Tennis Match';

  @override
  String doublesWhatsappMessageTemplate(
    Object team1Player1,
    Object team1Player2,
    Object team2Player1,
    Object team2Player2,
    Object score,
    Object location,
    Object date,
    Object appLink,
  ) {
    return '¡Hola! 🎾 Acabamos de jugar un partido de dobles y registramos el resultado en Tennis Match:\n\n$team1Player1 y $team1Player2\nvs\n$team2Player1 y $team2Player2\n\nMarcador: $score\nLugar: $location\nFecha: $date\n\n¡Descarga Tennis Match para guardar tus estadísticas y llevar el registro de tus partidos!\n$appLink\n\n¡Nos vemos en la cancha! 🎾';
  }

  @override
  String get dangerZoneTitle => 'Zona de peligro';

  @override
  String get deleteAccountButton => 'Eliminar mi cuenta';

  @override
  String get deleteAccountDialogTitle => '¿Eliminar tu cuenta?';

  @override
  String get deleteAccountWarning =>
      'Esto elimina tu perfil y estadísticas de forma permanente, y cerrará tu sesión — esta acción no se puede deshacer. Los partidos que ya jugaste seguirán visibles en el historial de los demás jugadores, ya que esa información también les pertenece a ellos, pero no podrás recuperar tu propia cuenta ni tus datos. Si vuelves a usar Tennis Match más adelante, empezarás desde cero.';

  @override
  String get deleteAccountConfirmWord => 'ELIMINAR';

  @override
  String deleteAccountConfirmHint(String word) {
    return 'Escribe $word para confirmar';
  }

  @override
  String get deleteAccountInProgress => 'Eliminando tu cuenta…';

  @override
  String get deleteAccountSuccess => 'Tu cuenta ha sido eliminada.';

  @override
  String get deleteAccountError =>
      'Ocurrió un error al eliminar tu cuenta. Inténtalo de nuevo.';

  @override
  String get recentActivityTitle => 'Actividad reciente';

  @override
  String get recentActivityCardSubtitle =>
      'Mira lo que se ha jugado en tu ciudad esta semana';

  @override
  String get recentActivityCardSeeAll => 'Ver todo';

  @override
  String recentActivityCityHeader(String city) {
    return 'Esta semana en $city';
  }

  @override
  String get recentActivityNoCityTitle => 'Sin ciudad configurada';

  @override
  String get recentActivityNoCitySubtitle =>
      'Configura tu ciudad en tu perfil para ver la actividad local de partidos.';

  @override
  String get recentActivityEmptyTitle => 'Sin partidos esta semana';

  @override
  String get recentActivityEmptySubtitle =>
      'Cuando los jugadores de tu ciudad registren un partido, aparecerá aquí.';

  @override
  String recentActivityWinnerLine(String winner, String loser) {
    return '$winner venció a $loser';
  }

  @override
  String recentActivityWinnerLineDoubles(String winner, String loser) {
    return '$winner vencieron a $loser';
  }

  @override
  String recentActivityTieLine(String player1, String player2) {
    return '$player1 y $player2 empataron';
  }

  @override
  String daysAgoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count días',
      one: 'Hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String playersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadores',
      one: '1 jugador',
    );
    return '$_temp0';
  }

  @override
  String notificationDeletionRequest(String name) {
    return '$name solicitó eliminar un partido';
  }

  @override
  String get statsByFormatTitle => 'Partidos por formato de puntuación';

  @override
  String get notYouSwitchAccount => '¿No eres tú? Usa otra cuenta';

  @override
  String get switchAccountTitle => '¿Cambiar de cuenta?';

  @override
  String get switchAccountBody =>
      'Se cerrará tu sesión y volverás a la pantalla de inicio para elegir otra cuenta.';

  @override
  String switchAccountSignedInAs(String email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get levelCo6 => '6ta categoría';

  @override
  String get levelCo5 => '5ta categoría';

  @override
  String get levelCo4 => '4ta categoría';

  @override
  String get levelCo3 => '3ra categoría';

  @override
  String get levelCo2 => '2da categoría';

  @override
  String get levelCo6Desc =>
      'Iniciación. Apenas estás aprendiendo a pelotear y sacar.';

  @override
  String get levelCo5Desc =>
      'Conoces las reglas, mantienes el juego básico y estás jugando tus primeros torneos.';

  @override
  String get levelCo4Desc =>
      'Intermedio. Mantienes peloteos consistentes, sacas con regularidad y estás iniciando en competencias.';

  @override
  String get levelCo3Desc =>
      'Intermedio-alto. Dominas todos los golpes, tienes buena táctica y juegas torneos con frecuencia.';

  @override
  String get levelCo2Desc =>
      'Jugador avanzado de club. La categoría más alta del tenis aficionado.';

  @override
  String get levelNtrpLow => '1.5 o menos';

  @override
  String get levelNtrpHigh => '5.5 o más';

  @override
  String get levelNtrpDesc15 =>
      'Estás empezando. Trabajas en lograr que la bola entre en juego.';

  @override
  String get levelNtrpDesc20 =>
      'Tienes algo de experiencia en cancha pero aún te falta consistencia y juego de partido.';

  @override
  String get levelNtrpDesc25 =>
      'Puedes mantener un peloteo corto a ritmo lento.';

  @override
  String get levelNtrpDesc30 =>
      'Bastante consistente a ritmo medio, con poco control de dirección, profundidad y potencia.';

  @override
  String get levelNtrpDesc35 =>
      'Golpes más confiables y algo de control de dirección, pero todavía cometes errores no forzados.';

  @override
  String get levelNtrpDesc40 =>
      'Golpes confiables, colocas la bola y empiezas a usar efectos y variedad.';

  @override
  String get levelNtrpDesc45 =>
      'Empiezas a controlar ritmo y efecto y te mantienes consistente bajo presión.';

  @override
  String get levelNtrpDesc50 =>
      'Golpes fuertes y confiables con buena táctica. Jugador de torneos con experiencia.';

  @override
  String get levelNtrpDesc55 => 'Jugador competitivo de nivel de torneo.';

  @override
  String get levelPickerHint => '¿No estás seguro? Elige el más bajo.';

  @override
  String get levelSuggestedTag => 'Sugerido';

  @override
  String get levelPromptTitle => 'Elige tu nivel de juego';

  @override
  String get levelPromptBody =>
      'Mejoramos los niveles de juego para que encuentres jugadores más parecidos a ti. Elige el que mejor te describe.';

  @override
  String get levelPromptChoose => 'Elegir nivel';

  @override
  String get levelFilterTitle => 'Nivel de juego';

  @override
  String get levelFilterAll => 'Todos los niveles';

  @override
  String get levelFilterFrom => 'Desde';

  @override
  String get levelFilterTo => 'Hasta';

  @override
  String get levelFilterClear => 'Quitar filtro';

  @override
  String get levelFilterHiddenNote =>
      'Los jugadores sin nivel se ocultan mientras el filtro está activo.';

  @override
  String get levelFilterApply => 'Aplicar';

  @override
  String linkedMatchNote(Object name) {
    return '$name tiene 2 días para confirmar este partido; si no responde, se confirma automáticamente.';
  }

  @override
  String linkedOpponentSuggestion(Object name) {
    return '$name está en la app. ¿Vincularlo?';
  }

  @override
  String get linkSuggestionYes => 'Vincular';

  @override
  String get linkSuggestionNo => 'Ahora no';

  @override
  String get sendForConfirmation => 'Enviar para confirmación';

  @override
  String linkedMatchSent(Object name) {
    return '¡Enviado! Se le pedirá a $name que confirme el partido.';
  }

  @override
  String get linkedLimitDaily =>
      'Tienes demasiados partidos esperando confirmación o rechazados (máximo 5). Espera las respuestas e inténtalo de nuevo.';

  @override
  String linkedLimitOpponent(Object name) {
    return 'Ya le enviaste un partido a $name en las últimas 24 horas. Espera su respuesta o inténtalo mañana.';
  }

  @override
  String get linkedConfirmTitle => 'Confirmar partido';

  @override
  String linkedConfirmQuestion(Object name) {
    return '$name registró este partido contigo. ¿Es correcto?';
  }

  @override
  String get linkedConfirmButton => 'Confirmar';

  @override
  String get linkedRejectButton => 'Rechazar';

  @override
  String get linkedRejectDialogTitle => '¿Rechazar este partido?';

  @override
  String get linkedRejectDialogBody =>
      'Se avisará al otro jugador y el partido no contará.';

  @override
  String get linkedConfirmedSnack => 'Partido confirmado';

  @override
  String get linkedRejectedSnack => 'Partido rechazado';

  @override
  String get linkedNoLongerPending =>
      'Este partido ya fue respondido o retirado.';

  @override
  String linkedAutoConfirmOn(Object date) {
    return 'Se confirma automáticamente el $date';
  }

  @override
  String notificationLinkedConfirm(Object name) {
    return '$name registró un partido contigo — confírmalo';
  }

  @override
  String notificationLinkedRejected(Object name) {
    return '$name rechazó el partido que registraste';
  }

  @override
  String get awaitingConfirmationTitle => 'Esperando confirmación';

  @override
  String get linkedWithdrawButton => 'Retirar';

  @override
  String get linkedWithdrawDialogTitle => '¿Retirar este partido?';

  @override
  String get linkedWithdrawDialogBody => 'Se cancelará y no contará.';

  @override
  String linkedLimitPair(Object name) {
    return 'Puedes registrar hasta 3 partidos confirmados al día con $name. Así mantenemos el ranking justo. Inténtalo mañana.';
  }

  @override
  String get appTourMenu => 'Tour de la app';

  @override
  String get tourSkip => 'Omitir';

  @override
  String get tourBack => 'Atrás';

  @override
  String get tourNext => 'Siguiente';

  @override
  String get tourWelcomeTitle => '¡Bienvenido a Tennis Match!';

  @override
  String get tourWelcomeBody =>
      'Un recorrido rápido (como un minuto) para mostrarte la app. Puedes omitirlo en cualquier momento.';

  @override
  String get tourProfileTitle => 'Tu perfil';

  @override
  String get tourProfileBody =>
      'Define aquí tu nivel y tu disponibilidad para que otros jugadores te encuentren. Toca la tarjeta para editarlos.';

  @override
  String get tourLogTitle => 'Registrar partido';

  @override
  String get tourLogBody =>
      'Registra aquí tus resultados de sencillos o dobles, incluso contra jugadores que aún no están en la app.';

  @override
  String get tourFindTitle => 'Buscar jugadores';

  @override
  String get tourFindBody =>
      'Busca jugadores en tu ciudad, filtra por nivel y envía una solicitud de partido.';

  @override
  String get tourRequestsTitle => 'Solicitudes de partido';

  @override
  String get tourRequestsBody =>
      'Acepta o rechaza solicitudes aquí. La campana de arriba te avisa cuando hay novedades.';

  @override
  String get tourScheduledTitle => 'Mis partidos programados';

  @override
  String get tourScheduledBody =>
      'Los partidos acordados están aquí. Chatea con tu rival y registra el resultado después de jugar.';

  @override
  String get tourActivityTitle => 'Mi actividad';

  @override
  String get tourActivityBody =>
      'Tu historial de partidos, estadísticas y logros.';

  @override
  String get tourRankingTitle => 'Ranking';

  @override
  String get tourRankingBody =>
      'La clasificación de tu ciudad. Aparecerás después de jugar 5 partidos válidos para el ranking contra jugadores registrados en la app.';

  @override
  String get tourMenuTitle => 'Menú';

  @override
  String get tourMenuBody =>
      'Aquí están tu perfil, comentarios, Acerca de y Cerrar sesión. Puedes repetir este recorrido desde este menú cuando quieras.';

  @override
  String get tourFinalTitle => '¡Todo listo!';

  @override
  String get tourFinalBody =>
      'Encuentra un jugador cerca de ti y juega tu primer partido.';

  @override
  String get tourFinalButton => 'Ve a buscar tu primer Tennis Match';

  @override
  String get updateRequiredTitle => 'Actualización requerida';

  @override
  String get updateRequiredBody =>
      'Hay una nueva versión de Tennis Match disponible. Actualiza para seguir usando la app.';

  @override
  String get updateNow => 'Actualizar ahora';
}
