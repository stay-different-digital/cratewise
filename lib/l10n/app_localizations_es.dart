// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navSearch => 'Buscar';

  @override
  String get navCollection => 'Colección';

  @override
  String get navWishlist => 'Lista de deseos';

  @override
  String get navStatistics => 'Estadísticas';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get searchHint => 'Artista, álbum o sello…';

  @override
  String get searchClearTooltip => 'Borrar búsqueda';

  @override
  String get searchEmptyTitle => 'Buscar en Discogs';

  @override
  String get searchEmptyBody =>
      'Escribe el nombre de un artista, álbum o sello para buscar.';

  @override
  String get searchNoResultsTitle => 'Sin resultados';

  @override
  String get searchNoResultsBody => 'Prueba con otro término de búsqueda.';

  @override
  String get searchSelectResultTitle => 'Selecciona un resultado';

  @override
  String get searchSelectResultBody =>
      'Toca un resultado para ver sus detalles.';

  @override
  String get searchFilterRelease => 'Release';

  @override
  String get searchFilterArtist => 'Artista';

  @override
  String get searchFilterLabel => 'Sello';

  @override
  String get filterButtonTooltip => 'Filtrar';

  @override
  String get searchFilterSheetTitle => 'Filtros de búsqueda';

  @override
  String get searchScopeTitle => 'Buscar en';

  @override
  String get sortTitle => 'Ordenar';

  @override
  String get filtersClearAll => 'Borrar todo';

  @override
  String get filtersApply => 'Aplicar';

  @override
  String get searchSortRelevance => 'Relevancia';

  @override
  String get sortNewestFirst => 'Más recientes primero';

  @override
  String get sortOldestFirst => 'Más antiguos primero';

  @override
  String get searchVinylOnly => 'Solo vinilo';

  @override
  String get searchNoResultsVinylOnlyBody =>
      'Ningún vinilo coincide con esta búsqueda.';

  @override
  String get searchShowAllFormats => 'Mostrar todos los formatos';

  @override
  String get cachedResultsBanner => 'Mostrando resultados guardados';

  @override
  String get collectionSearchHint => 'Buscar en la colección…';

  @override
  String get collectionEmptyTitle => 'Tu colección está vacía';

  @override
  String get collectionOfflineNote =>
      'Tu colección se guarda en este dispositivo y funciona sin Internet.';

  @override
  String collectionNoResultsTitle(String query) {
    return 'Sin resultados para «$query»';
  }

  @override
  String get collectionNoResultsBody => 'Prueba con otro artista o título.';

  @override
  String get wishlistSearchHint => 'Buscar en la lista de deseos…';

  @override
  String get wishlistEmptyTitle => 'Tu lista de deseos está vacía';

  @override
  String get wishlistOfflineNote =>
      'Tu lista de deseos se guarda en este dispositivo y funciona sin Internet.';

  @override
  String wishlistNoResultsTitle(String query) {
    return 'Sin resultados para «$query»';
  }

  @override
  String get wishlistNoResultsBody => 'Prueba con otro artista o título.';

  @override
  String get addViaSearchHint =>
      'Usa la pestaña Buscar para encontrar y agregar lanzamientos.';

  @override
  String get calculating => 'Calculando…';

  @override
  String get settingsAutoSync => 'Sincronizar automáticamente con Discogs';

  @override
  String get settingsAutoSyncSubtitle =>
      'Los discos que añadas a tu colección o lista de deseos se envían de inmediato a tu cuenta de Discogs.';

  @override
  String get settingsAutoSyncNeedsAccount =>
      'Conecta tu cuenta de Discogs arriba para usar esta opción.';

  @override
  String get settingsAutoSyncTurnedOff =>
      'Desactivado porque Discogs rechazó tu token. Vuelve a conectar y actívalo de nuevo.';

  @override
  String settingsAutoSyncConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¿Enviar $count discos a Discogs?',
      one: '¿Enviar 1 disco a Discogs?',
    );
    return '$_temp0';
  }

  @override
  String get settingsAutoSyncConfirmBody =>
      'Los discos de tu colección o lista de deseos que aún no están en Discogs se añadirán a tu cuenta de Discogs. Los que ya están no se añaden dos veces.';

  @override
  String get settingsAutoSyncConfirmAction => 'Activar';

  @override
  String get settingsAutoSyncRunning => 'Sincronizando con Discogs…';

  @override
  String settingsAutoSyncLastRun(String time, int sent, int added) {
    return 'Última sincronización $time: $sent enviados, $added añadidos.';
  }

  @override
  String settingsAutoSyncLastRunProblem(String time, String problem) {
    return 'Última sincronización $time: $problem Se volverá a intentar.';
  }

  @override
  String get settingsAutoSyncProblemNoConnection => 'Sin conexión.';

  @override
  String get settingsAutoSyncProblemDiscogsBusy => 'Discogs estaba ocupado.';

  @override
  String get settingsAutoSyncProblemFailed => 'Algo salió mal.';

  @override
  String get settingsImportExport => 'Importar y exportar';

  @override
  String get settingsImportExportSubtitle =>
      'Mover registros hacia y desde Discogs o archivos CSV';

  @override
  String get settingsFailedActions => 'Acciones fallidas';

  @override
  String get settingsFailedActionsSubtitle =>
      'Ver acciones pendientes de reintento';

  @override
  String get settingsThumbnailCache => 'Caché de miniaturas';

  @override
  String get settingsLocalData => 'Datos locales';

  @override
  String get settingsClearCollection => 'Borrar colección';

  @override
  String get settingsClearWishlist => 'Borrar lista de deseos';

  @override
  String get settingsTourRestart => 'Reiniciar recorrido';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Configuración del sistema';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionClear => 'Borrar';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageDutch => 'Nederlands';

  @override
  String get actionSave => 'Guardar';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get actionClose => 'Cerrar';

  @override
  String get searchSaveTooltip => 'Guardar búsqueda';

  @override
  String get searchNameHint => 'Nombre de la búsqueda';

  @override
  String searchSavedSnack(String name) {
    return 'Búsqueda \"$name\" guardada';
  }

  @override
  String get savedSearchesTooltip => 'Búsquedas guardadas';

  @override
  String get searchErrorNoToken =>
      'Conecta un token de Discogs en Ajustes para buscar.';

  @override
  String get searchErrorInvalidToken =>
      'Tu token de Discogs no es válido. Vuelve a conectarte en Ajustes.';

  @override
  String get searchErrorRateLimited =>
      'Demasiadas solicitudes. Espera un momento e inténtalo de nuevo.';

  @override
  String get searchErrorNetwork =>
      'Sin conexión a internet. Tu colección y tu lista de deseos siguen disponibles sin conexión.';

  @override
  String get searchErrorStorage =>
      'No se pudo cargar tu token guardado. Inténtalo de nuevo.';

  @override
  String get searchErrorDiscogs =>
      'No se pudo contactar con Discogs. Inténtalo de nuevo.';

  @override
  String retryInSeconds(int seconds) {
    return 'Reintentar en $seconds s';
  }

  @override
  String get loadMoreFailed =>
      'No se pudieron cargar más: toca para reintentar';

  @override
  String resultRange(int shown, int total) {
    return '1–$shown de $total';
  }

  @override
  String get savedFiltersTooltip => 'Filtros guardados';

  @override
  String filtersActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filtros activos',
      one: '1 filtro activo',
    );
    return '$_temp0';
  }

  @override
  String get collectionLoadFailed =>
      'No se pudo cargar tu colección desde el dispositivo.';

  @override
  String get wishlistLoadFailed =>
      'No se pudo cargar tu lista de deseos desde el dispositivo.';

  @override
  String get collectionRefreshFailed =>
      'No se pudo actualizar tu colección. Inténtalo de nuevo.';

  @override
  String get wishlistRefreshFailed =>
      'No se pudo actualizar tu lista de deseos. Inténtalo de nuevo.';

  @override
  String get collectionShakeEmpty =>
      'Tu colección está vacía: añade primero algunos discos.';

  @override
  String get wishlistShakeEmpty =>
      'Tu lista de deseos está vacía: añade primero algunos discos.';

  @override
  String get settingsDuplicates => 'Posibles duplicados';

  @override
  String get settingsDuplicatesSubtitle =>
      'Revisa los discos que quizá estén dos veces en tus listas';

  @override
  String get settingsSavedSearches => 'Búsquedas y filtros guardados';

  @override
  String get settingsSavedSearchesSubtitle =>
      'Gestiona tus búsquedas y filtros guardados';

  @override
  String get settingsClearCollectionConfirmTitle => '¿Borrar la colección?';

  @override
  String get settingsClearWishlistConfirmTitle => '¿Borrar la lista de deseos?';

  @override
  String settingsClearConfirmBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Esto elimina los $count elementos de este dispositivo de forma permanente. Tu cuenta de Discogs no se ve afectada.',
      one:
          'Esto elimina 1 elemento de este dispositivo de forma permanente. Tu cuenta de Discogs no se ve afectada.',
    );
    return '$_temp0';
  }

  @override
  String settingsClearedCollection(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se borraron $count elementos de tu colección.',
      one: 'Se borró 1 elemento de tu colección.',
    );
    return '$_temp0';
  }

  @override
  String settingsClearedWishlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se borraron $count elementos de tu lista de deseos.',
      one: 'Se borró 1 elemento de tu lista de deseos.',
    );
    return '$_temp0';
  }

  @override
  String get settingsClearCollectionFailed => 'No se pudo borrar tu colección.';

  @override
  String get settingsClearWishlistFailed =>
      'No se pudo borrar tu lista de deseos.';

  @override
  String get shortcutsTitle => 'Atajos de teclado';

  @override
  String get shortcutSwitchTab => 'Cambiar de pestaña';

  @override
  String get shortcutBack => 'Atrás';

  @override
  String get shortcutBackKeys => '⌘[ o Esc';

  @override
  String get shortcutReturnKey => 'Intro';

  @override
  String get shortcutOpen => 'Abrir el elemento seleccionado';

  @override
  String get shortcutShowList => 'Mostrar atajos de teclado';

  @override
  String get noCoverImage => 'Sin portada';

  @override
  String get inYourCollection => 'En tu colección';

  @override
  String get onYourWishlist => 'En tu lista de deseos';

  @override
  String get filterSaveTooltip => 'Guardar filtro';

  @override
  String get filterNameHint => 'Nombre del filtro';

  @override
  String filterSavedSnack(String name) {
    return 'Filtro \"$name\" guardado';
  }

  @override
  String get filterCollectionTitle => 'Filtrar colección';

  @override
  String get filterWishlistTitle => 'Filtrar lista de deseos';

  @override
  String get filterDecade => 'Década';

  @override
  String get filterFormat => 'Formato';

  @override
  String get filterLabel => 'Sello';

  @override
  String get filterGenre => 'Género';

  @override
  String get filterStyle => 'Estilo';

  @override
  String get filterMediaCondition => 'Estado del disco';

  @override
  String get filterSleeveCondition => 'Estado de la funda';

  @override
  String get filterTag => 'Etiqueta';

  @override
  String get filterStorageLocation => 'Ubicación';

  @override
  String get filterSyncStatus => 'Estado de sincronización';

  @override
  String get filterCoverImage => 'Portada';

  @override
  String get filterHasCover => 'Con portada';

  @override
  String get filterNoCover => 'Sin portada';

  @override
  String get filterTargetPrice => 'Precio objetivo';

  @override
  String get filterHasTargetPrice => 'Con precio objetivo';

  @override
  String get filterNoTargetPrice => 'Sin precio objetivo';

  @override
  String get syncStatusLocalOnly => 'Guardado en este dispositivo';

  @override
  String get syncStatusSynced => 'Sincronizado';

  @override
  String get syncStatusPending => 'Pendiente de sincronizar';

  @override
  String get syncStatusFailed => 'Error de sincronización';

  @override
  String get syncStatusConflict => 'Requiere revisión';

  @override
  String get syncStatusOffline => 'Sin conexión';

  @override
  String get actionRemove => 'Eliminar';

  @override
  String get untitled => '(Sin título)';

  @override
  String get detailStatus => 'Estado';

  @override
  String get detailCountry => 'País';

  @override
  String get detailReleased => 'Publicado';

  @override
  String get detailDiscogsId => 'ID de Discogs';

  @override
  String get detailNotes => 'Notas';

  @override
  String get detailAdded => 'Añadido';

  @override
  String get detailUpdated => 'Actualizado';

  @override
  String get detailRefreshFailed =>
      'No se pudo actualizar. Inténtalo de nuevo.';

  @override
  String get detailNoInternet => 'Sin conexión a internet.';

  @override
  String get detailNotesSaved => 'Notas guardadas.';

  @override
  String get detailRemoveFailed =>
      'No se pudo eliminar el elemento. Inténtalo de nuevo.';

  @override
  String get detailEditNotes => 'Editar notas';

  @override
  String get detailNotesSaveFailed =>
      'No se pudieron guardar las notas. Inténtalo de nuevo.';

  @override
  String get detailNotFound => 'Elemento no encontrado.';

  @override
  String get detailNotFoundBody =>
      'Es posible que este elemento se haya eliminado del dispositivo.';

  @override
  String get detailLoadFailed =>
      'No se pudo cargar este elemento desde el dispositivo.';

  @override
  String get detailAlsoRemoveWantlist =>
      'Eliminar también de mi wantlist de Discogs';

  @override
  String get detailDiscogsNotAffected =>
      'Tu cuenta de Discogs no se ve afectada.';

  @override
  String get detailRemoveWishlistBody =>
      'Esto elimina el elemento de tu lista de deseos de Cratewise.';

  @override
  String get detailTagsSaved => 'Etiquetas guardadas.';

  @override
  String get detailRemoveCollectionTitle => '¿Eliminar de Cratewise?';

  @override
  String get detailRemoveCollectionBody =>
      'Esto elimina el elemento de tu colección de Cratewise.';

  @override
  String get detailAlsoRemoveDiscogsCollection =>
      'Eliminar también de mi colección de Discogs';

  @override
  String get detailDiscogsCollectionNotAffected =>
      'Tu colección de Discogs no se ve afectada.';

  @override
  String get detailStorageSaved => 'Ubicación guardada.';

  @override
  String get detailConditionsSaved => 'Estado guardado.';

  @override
  String get detailCollectionItemTitle => 'Elemento de la colección';

  @override
  String get detailEditConditions => 'Editar estado';

  @override
  String get detailEditTags => 'Editar etiquetas';

  @override
  String get detailEditStorage => 'Editar ubicación';

  @override
  String get detailRemoveFromCratewise => 'Eliminar de Cratewise';

  @override
  String get detailConditionsSaveFailed =>
      'No se pudo guardar el estado. Inténtalo de nuevo.';

  @override
  String get detailStorageSaveFailed =>
      'No se pudo guardar la ubicación. Inténtalo de nuevo.';

  @override
  String get detailAddTagHint => 'Añade una etiqueta';

  @override
  String get detailAddTag => 'Añadir etiqueta';

  @override
  String get detailTagsSaveFailed =>
      'No se pudieron guardar las etiquetas. Inténtalo de nuevo.';

  @override
  String get detailPersonalNotes => 'Notas personales';

  @override
  String get detailMedia => 'Disco';

  @override
  String get detailSleeve => 'Funda';

  @override
  String get detailLocation => 'Ubicación';

  @override
  String get detailTags => 'Etiquetas';

  @override
  String get detailTargetPriceSaved => 'Precio objetivo guardado.';

  @override
  String get detailRemoveWishlistTitle => '¿Quitar de la lista de deseos?';

  @override
  String get detailWishlistItemTitle => 'Elemento de la lista de deseos';

  @override
  String get detailAddToCollection => 'Añadir a la colección';

  @override
  String get detailEditTargetPrice => 'Editar precio objetivo';

  @override
  String get detailRemoveFromWishlist => 'Quitar de la lista de deseos';

  @override
  String get detailInvalidPrice =>
      'Introduce un precio válido o déjalo vacío para borrarlo.';

  @override
  String get detailLeaveEmptyToClear => 'Déjalo vacío para borrarlo';

  @override
  String get detailTargetPriceSaveFailed =>
      'No se pudo guardar el precio objetivo. Inténtalo de nuevo.';

  @override
  String get detailNotSet => 'Sin definir';

  @override
  String get detailAddedToCollection => 'Añadido a tu colección';

  @override
  String get detailAlreadyInCollection => 'Ya está en tu colección';

  @override
  String get detailCollectionQueued =>
      'No se pudo guardar en la colección: se reintentará.';

  @override
  String get detailAddedToWishlist => 'Añadido a tu lista de deseos';

  @override
  String get detailAlreadyInWishlist => 'Ya está en tu lista de deseos';

  @override
  String get detailWishlistQueued =>
      'No se pudo guardar en la lista de deseos: se reintentará.';

  @override
  String get detailRemoveCollectionFailed =>
      'No se pudo quitar de la colección. Inténtalo de nuevo.';

  @override
  String get detailRemoveFromCollectionTitle => '¿Quitar de la colección?';

  @override
  String get detailRemovedFromCollection => 'Quitado de tu colección';

  @override
  String get detailRemoveWishlistFailed =>
      'No se pudo quitar de la lista de deseos. Inténtalo de nuevo.';

  @override
  String get detailRemovedFromWishlist => 'Quitado de tu lista de deseos';

  @override
  String get detailReleaseTitle => 'Detalles del lanzamiento';

  @override
  String get detailRemoveFromCollection => 'Quitar de la colección';

  @override
  String get detailAdding => 'Añadiendo…';

  @override
  String get detailInCollection => 'En la colección';

  @override
  String get detailAddToWishlist => 'Añadir a la lista de deseos';

  @override
  String get detailInWishlist => 'En la lista de deseos';

  @override
  String get detailTracklist => 'Lista de canciones';

  @override
  String get detailIdentifiers => 'Identificadores';

  @override
  String get detailReleaseNotes => 'Notas del lanzamiento';

  @override
  String get detailErrorNoToken =>
      'Conecta un token de Discogs en Ajustes para ver los detalles.';

  @override
  String get detailErrorNetwork =>
      'Sin conexión a internet. Abre este lanzamiento con conexión para poder verlo sin conexión.';

  @override
  String detailCachedBanner(String date) {
    return 'Datos guardados · actualizados el $date';
  }

  @override
  String detailShowReleasesOf(String label) {
    return 'Mostrar lanzamientos de $label';
  }

  @override
  String imageXofY(int index, int count) {
    return 'Imagen $index de $count';
  }

  @override
  String get statsLoadFailed => 'No se pudieron cargar las estadísticas.';

  @override
  String get statsByDecade => 'Por década';

  @override
  String get statsByFormat => 'Por formato';

  @override
  String get statsByGenre => 'Por género';

  @override
  String get statsByStyle => 'Por estilo';

  @override
  String get statsOverview => 'Resumen';

  @override
  String get statsRecords => 'Discos';

  @override
  String get statsArtists => 'Artistas';

  @override
  String get statsLabels => 'Sellos';

  @override
  String get statsNoYear => 'Sin año';

  @override
  String get ieImportCollectionDiscogs => 'Importar colección desde Discogs';

  @override
  String get ieImportWishlistDiscogs =>
      'Importar lista de deseos desde Discogs';

  @override
  String get ieExportCollectionDiscogs => 'Exportar colección a Discogs';

  @override
  String get ieExportWishlistDiscogs => 'Exportar lista de deseos a Discogs';

  @override
  String get ieExportCollectionCsv => 'Exportar colección a CSV';

  @override
  String get ieExportWishlistCsv => 'Exportar lista de deseos a CSV';

  @override
  String get ieImportCollectionCsv => 'Importar colección desde CSV';

  @override
  String get ieImportWishlistCsv => 'Importar lista de deseos desde CSV';

  @override
  String get ieViewHistory => 'Ver historial de importación y exportación';

  @override
  String get ieRemovalsToSync => 'Eliminaciones pendientes en Discogs';

  @override
  String get ieCsvFiles => 'Archivos CSV';

  @override
  String get ieHistory => 'Historial';

  @override
  String get syncReviewTitle => 'Revisar cambios de sincronización';

  @override
  String get nounCollection => 'colección';

  @override
  String get nounWishlist => 'lista de deseos';

  @override
  String csvChooseFileBody(String noun) {
    return 'Elige un archivo CSV exportado de Cratewise o Discogs para previsualizar la importación de tu $noun.';
  }

  @override
  String csvRowError(int row, String message) {
    return 'Fila $row: $message';
  }

  @override
  String andMore(int count) {
    return '…y $count más';
  }

  @override
  String get nothingToImport => 'Nada que importar';

  @override
  String importRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importar $count discos',
      one: 'Importar 1 disco',
    );
    return '$_temp0';
  }

  @override
  String savingYour(String noun) {
    return 'Guardando tu $noun…';
  }

  @override
  String addedTo(String noun) {
    return 'Añadido a la $noun';
  }

  @override
  String get importFailed => 'Error al importar';

  @override
  String get csvSelectFile => 'Selecciona un archivo CSV';

  @override
  String get csvChooseFile => 'Elegir archivo';

  @override
  String get importPreview => 'Vista previa de importación';

  @override
  String get csvFile => 'Archivo';

  @override
  String get csvTotalRows => 'Filas en total';

  @override
  String get readyToImport => 'Listo para importar';

  @override
  String get csvSkippedDuplicate => 'Omitido (duplicado)';

  @override
  String get csvErrors => 'Errores';

  @override
  String get csvValidationErrors => 'Errores de validación';

  @override
  String get csvChooseDifferentFile => 'Elegir otro archivo';

  @override
  String get importComplete => 'Importación completada';

  @override
  String get countSkipped => 'Omitidos';

  @override
  String get countFailed => 'Fallidos';

  @override
  String get actionDone => 'Listo';

  @override
  String get csvCouldNotRead => 'No se pudo leer este archivo';

  @override
  String get csvReadFailed => 'Algo salió mal al leer el archivo.';

  @override
  String get actionTryAgain => 'Intentar de nuevo';

  @override
  String get importFromDiscogs => 'Importar desde Discogs';

  @override
  String get collectionPreview => 'Vista previa de la colección';

  @override
  String get wishlistPreview => 'Vista previa de la lista de deseos';

  @override
  String get importRateLimited =>
      'Discogs limitó las solicitudes y se agotaron los reintentos. Espera un minuto e inténtalo de nuevo.';

  @override
  String get importNoInternet =>
      'Sin conexión a internet. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get somethingWentWrongConnection =>
      'Algo salió mal. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String discogsListEmpty(String list) {
    return 'Tu $list de Discogs parece estar vacía.';
  }

  @override
  String importWillLink(int count, String noun) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementos ya están en tu $noun y se vincularán con Discogs.',
      one: '1 elemento ya está en tu $noun y se vinculará con Discogs.',
    );
    return '$_temp0';
  }

  @override
  String importInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos no se pueden importar porque falta información.',
      one: '1 elemento no se puede importar porque falta información.',
    );
    return '$_temp0';
  }

  @override
  String importPendingRemoval(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementos se eliminaron localmente y están pendientes de eliminar en Discogs; no se volverán a importar.',
      one:
          '1 elemento se eliminó localmente y está pendiente de eliminar en Discogs; no se volverá a importar.',
    );
    return '$_temp0';
  }

  @override
  String importAndLink(String records, String links) {
    return 'Importar $records + vincular $links';
  }

  @override
  String linkExisting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vincular $count elementos existentes',
      one: 'Vincular 1 elemento existente',
    );
    return '$_temp0';
  }

  @override
  String importingItem(int current, int total) {
    return 'Importando elemento $current de $total…';
  }

  @override
  String connectToImport(String noun) {
    return 'Conecta tu cuenta de Discogs en Ajustes para importar tu $noun.';
  }

  @override
  String exportAlreadyLinked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementos ya están vinculados a tu colección de Discogs y se omitirán.',
      one:
          '1 elemento ya está vinculado a tu colección de Discogs y se omitirá.',
    );
    return '$_temp0';
  }

  @override
  String exportAlreadyInWantlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementos ya están en tu wantlist de Discogs y se omitirán.',
      one: '1 elemento ya está en tu wantlist de Discogs y se omitirá.',
    );
    return '$_temp0';
  }

  @override
  String exportInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementos no se pueden exportar porque falta el ID de Discogs.',
      one: '1 elemento no se puede exportar porque falta el ID de Discogs.',
    );
    return '$_temp0';
  }

  @override
  String get nothingToExport => 'Nada que exportar';

  @override
  String exportRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exportar $count discos',
      one: 'Exportar 1 disco',
    );
    return '$_temp0';
  }

  @override
  String exportingItem(int current, int total) {
    return 'Exportando elemento $current de $total…';
  }

  @override
  String exportingYour(String noun) {
    return 'Exportando tu $noun…';
  }

  @override
  String connectToExport(String noun) {
    return 'Conecta tu cuenta de Discogs en Ajustes para exportar tu $noun.';
  }

  @override
  String get importTotalFound => 'Total encontrado';

  @override
  String get importNewItems => 'Elementos nuevos';

  @override
  String get importAlreadyLinked => 'Ya vinculados';

  @override
  String get importCannotImport => 'No se puede importar';

  @override
  String get importPendingRemovalLabel => 'Eliminación pendiente';

  @override
  String get importLinkedToDiscogs => 'Vinculados con Discogs';

  @override
  String get noDiscogsAccount => 'No hay ninguna cuenta de Discogs conectada';

  @override
  String get exportPreview => 'Vista previa de exportación';

  @override
  String get exportTotalLocal => 'Total de elementos locales';

  @override
  String get readyToExport => 'Listo para exportar';

  @override
  String get exportAlreadyLinkedLabel => 'Ya vinculados con Discogs';

  @override
  String get exportCannotExport => 'No se puede exportar';

  @override
  String get exportComplete => 'Exportación completada';

  @override
  String get exportAddedToDiscogs => 'Añadidos a Discogs';

  @override
  String get exportNotAvailable => 'Exportación no disponible';

  @override
  String recordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count discos',
      one: '1 disco',
    );
    return '$_temp0';
  }

  @override
  String existingItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos existentes',
      one: '1 elemento existente',
    );
    return '$_temp0';
  }
}
