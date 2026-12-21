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

  @override
  String get csvExportCollectionEmpty =>
      'Tu colección está vacía. Añade elementos antes de exportar.';

  @override
  String get csvExportWishlistEmpty =>
      'Tu lista de deseos está vacía. Añade elementos antes de exportar.';

  @override
  String get exportFailed => 'Error al exportar';

  @override
  String csvSampleRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Datos de ejemplo (primeras $count filas)',
      one: 'Datos de ejemplo (primera fila)',
    );
    return '$_temp0';
  }

  @override
  String exportRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Exportar $count filas',
      one: 'Exportar 1 fila',
    );
    return '$_temp0';
  }

  @override
  String rowsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filas exportadas',
      one: '1 fila exportada',
    );
    return '$_temp0';
  }

  @override
  String get csvFileGone =>
      'El archivo ya no está disponible. Vuelve a exportar.';

  @override
  String get csvRowsToExport => 'Filas para exportar';

  @override
  String get csvColumns => 'Columnas';

  @override
  String get csvNoData => 'No hay datos para mostrar';

  @override
  String get csvEmptyRow => '(fila vacía)';

  @override
  String get csvGenerating => 'Generando CSV…';

  @override
  String get csvShareAgain => 'Compartir de nuevo';

  @override
  String historyShowing(int shown, int total) {
    return 'Mostrando $shown de $total tareas';
  }

  @override
  String get historyEntryDeleted => 'Entrada eliminada';

  @override
  String get actionUndo => 'Deshacer';

  @override
  String get historyTitle => 'Historial de importación y exportación';

  @override
  String get historyLoadMore => 'Cargar más';

  @override
  String get historyRoute => 'Ruta';

  @override
  String get historyStarted => 'Iniciado';

  @override
  String get historyEmpty => 'Aún no hay historial';

  @override
  String get historyEmptyBody =>
      'Las importaciones y exportaciones aparecerán aquí.';

  @override
  String get historyLoadFailed =>
      'No se pudo cargar el historial desde el dispositivo.';

  @override
  String get jobCompleted => 'Completado';

  @override
  String get jobCompletedWithErrors => 'Completado con errores';

  @override
  String get jobRunning => 'En curso';

  @override
  String get jobIdle => 'Inactivo';

  @override
  String get jobValidating => 'Validando';

  @override
  String get jobPreviewing => 'Vista previa';

  @override
  String get jobCancelled => 'Cancelado';

  @override
  String get jobAutoSync => 'Sincronización automática con Discogs';

  @override
  String get jobTwoWaySync => 'Sincronización bidireccional con Discogs';

  @override
  String get jobSent => 'Enviados';

  @override
  String get jobExported => 'Exportados';

  @override
  String get failedClearAllTitle => '¿Borrar todas las acciones fallidas?';

  @override
  String get failedClearAllBody =>
      'Todas las acciones fallidas se eliminarán de forma permanente. No se puede deshacer.';

  @override
  String retryingXofY(int current, int total) {
    return 'Reintentando $current de $total…';
  }

  @override
  String get failedRetryAll => 'Reintentar todo';

  @override
  String get failedTypeRefresh => 'Actualizar información del lanzamiento';

  @override
  String get failedTypeCacheCover => 'Guardar portada';

  @override
  String get failedTypeUpdateCollection =>
      'Actualizar elemento de la colección';

  @override
  String get failedTypeRemoveCollection => 'Quitar de la colección';

  @override
  String get failedTypeAddWishlist => 'Añadir a la lista de deseos';

  @override
  String get failedTypeUpdateWishlist =>
      'Actualizar elemento de la lista de deseos';

  @override
  String get failedQueued => 'En cola';

  @override
  String get failedAbandoned => 'Abandonado';

  @override
  String get failedMsgRefreshed => 'Información del lanzamiento actualizada.';

  @override
  String get failedMsgNoToken =>
      'Conecta tu cuenta de Discogs para reintentar.';

  @override
  String get failedMsgRateLimited =>
      'Demasiadas solicitudes: inténtalo en breve.';

  @override
  String get failedMsgNetwork => 'Red no disponible: inténtalo más tarde.';

  @override
  String get failedMsgRefreshFailed =>
      'Error al actualizar: inténtalo más tarde.';

  @override
  String get failedMsgCoverCached => 'Portada guardada.';

  @override
  String get failedMsgNoCover =>
      'No hay portada disponible para este lanzamiento.';

  @override
  String get failedMsgCoverFailed =>
      'No se pudo guardar la portada: inténtalo más tarde.';

  @override
  String get failedMsgAddedCollection => 'Elemento añadido a la colección.';

  @override
  String get failedMsgAlreadyCollection => 'Ya está en tu colección.';

  @override
  String get failedMsgInvalid =>
      'Error al reintentar: los datos del elemento no son válidos.';

  @override
  String get failedMsgCollectionSaveFailed =>
      'No se pudo guardar en la colección: inténtalo más tarde.';

  @override
  String get failedMsgAddedWishlist => 'Elemento añadido a la lista de deseos.';

  @override
  String get failedMsgAlreadyWishlist => 'Ya está en tu lista de deseos.';

  @override
  String get failedMsgWishlistSaveFailed =>
      'No se pudo guardar en la lista de deseos: inténtalo más tarde.';

  @override
  String get failedMsgNoRetry => 'No se puede reintentar este tipo de acción.';

  @override
  String get failedAttempts => 'Intentos';

  @override
  String get failedLastTried => 'Último intento';

  @override
  String get failedEmpty => 'No hay acciones fallidas';

  @override
  String get failedEmptyBody => 'Todo está al día.';

  @override
  String get failedLoadFailed =>
      'No se pudieron cargar las acciones fallidas desde el dispositivo.';

  @override
  String get pendingIntroCollection =>
      'Estos discos se eliminaron localmente y se quitarán de tu colección de Discogs cuando confirmes.';

  @override
  String get pendingIntroWantlist =>
      'Estos discos se eliminaron localmente y se quitarán de tu wantlist de Discogs cuando confirmes.';

  @override
  String get pendingIntroBoth =>
      'Estos discos se eliminaron localmente y se quitarán de tu colección y wantlist de Discogs cuando confirmes.';

  @override
  String pendingRemoveN(int count) {
    return 'Quitar $count de Discogs';
  }

  @override
  String removingItem(int current, int total) {
    return 'Quitando elemento $current de $total…';
  }

  @override
  String get removingFromDiscogs => 'Quitando de Discogs…';

  @override
  String removedFromDiscogsCount(int count) {
    return 'Quitados de Discogs: $count';
  }

  @override
  String couldNotRemoveCount(int count) {
    return 'No se pudieron quitar: $count';
  }

  @override
  String get pendingEmptyBody =>
      'Los discos que elimines y quieras quitar también de Discogs aparecerán aquí.';

  @override
  String get pendingTitle => 'Eliminaciones por sincronizar';

  @override
  String get pendingComplete => 'Eliminaciones completadas';

  @override
  String get pendingEmpty => 'Nada que quitar';

  @override
  String get pendingNoToken =>
      'Conecta tu cuenta de Discogs en Ajustes para sincronizar las eliminaciones.';

  @override
  String get pendingLoadFailed =>
      'No se pudieron cargar las eliminaciones pendientes.';

  @override
  String get syncNoToken =>
      'Vincula tu cuenta de Discogs en Ajustes para sincronizar.';

  @override
  String syncDone(int count) {
    return '$count sincronizado(s).';
  }

  @override
  String syncFailedCount(int count) {
    return '$count fallido(s).';
  }

  @override
  String get syncStoppedEarly =>
      'Se detuvo antes; inténtalo de nuevo para terminar.';

  @override
  String syncingXofY(int current, int total) {
    return 'Sincronizando $current de $total…';
  }

  @override
  String syncNChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sincronizar $count cambios',
      one: 'Sincronizar 1 cambio',
    );
    return '$_temp0';
  }

  @override
  String get syncRateLimited =>
      'Discogs está ocupado. Inténtalo dentro de unos minutos.';

  @override
  String get syncLoadFailed =>
      'No se pudieron cargar tus listas de Discogs. Inténtalo más tarde.';

  @override
  String get syncAllInSync => 'Todo está sincronizado.';

  @override
  String get syncKindLocalNew => 'nuevos aquí';

  @override
  String get syncKindRemoteNew => 'nuevos en Discogs';

  @override
  String get syncKindLocalChanged => 'cambiados aquí';

  @override
  String get syncKindRemoteChanged => 'cambiados en Discogs';

  @override
  String get syncKindPendingDeletion => 'pendientes de eliminar en Discogs';

  @override
  String get syncKindDuplicate => 'por vincular';

  @override
  String get syncKindConflict => 'en conflicto';

  @override
  String get syncKindUnsupported => 'no compatibles';

  @override
  String get syncDescLocalNew => 'Solo en Cratewise. Se añadirá a Discogs.';

  @override
  String get syncDescRemoteNew => 'Solo en Discogs. Se añadirá aquí.';

  @override
  String get syncDescLocalChanged => 'Cambiado aquí. Se enviará a Discogs.';

  @override
  String get syncDescRemoteChanged =>
      'Cambiado en Discogs. Se actualizará aquí.';

  @override
  String get syncDescPendingDeletion =>
      'Lo eliminaste aquí. ¿Quitarlo también de Discogs?';

  @override
  String get syncDescDuplicateChoice =>
      'También en Discogs, con otros datos. ¿Qué versión es la correcta?';

  @override
  String get syncDescDuplicate => 'También en Discogs. Se vinculará.';

  @override
  String get syncDescBothChanged => 'Cambiado aquí y en Discogs.';

  @override
  String get syncDescRemovedOnDiscogs => 'Ya no está en Discogs.';

  @override
  String get syncDescDifferent => 'Distinto aquí y en Discogs.';

  @override
  String get syncDescUnsupported =>
      'Discogs tiene un valor que Cratewise no puede guardar. Omitido.';

  @override
  String syncHere(String details) {
    return 'Aquí: $details';
  }

  @override
  String syncDiscogsSide(String details) {
    return 'Discogs: $details';
  }

  @override
  String get syncKeepMine => 'Mantener la mía';

  @override
  String get syncUseDiscogs => 'Usar Discogs';

  @override
  String get syncSkip => 'Omitir';

  @override
  String get syncEmpty => '(vacío)';

  @override
  String get syncOffline =>
      'Estás sin conexión. Sincronizar con Discogs requiere conexión; no se cambió nada.';

  @override
  String get syncLastKnown => 'Último estado local conocido';

  @override
  String syncUnsentCollection(int count) {
    return 'Elementos de la colección aún no en Discogs: $count';
  }

  @override
  String syncUnsentWishlist(int count) {
    return 'Elementos de la lista de deseos aún no en Discogs: $count';
  }

  @override
  String syncRemovalsWaiting(int count) {
    return 'Eliminaciones pendientes en Discogs: $count';
  }

  @override
  String dupRelease(int id) {
    return 'Lanzamiento $id';
  }

  @override
  String get dupSameRelease => 'Mismo lanzamiento de Discogs';

  @override
  String get dupSameArtistTitleYear => 'Mismo artista, título y año';

  @override
  String get dupLoadFailed => 'No se pudieron buscar duplicados.';

  @override
  String get dupNone => 'No se encontraron posibles duplicados.';

  @override
  String get dupSaveFailed => 'No se pudo guardar. Inténtalo de nuevo.';

  @override
  String get dupKeepMultiple => 'Mantener como varias copias';

  @override
  String savedDeleted(String name) {
    return '\"$name\" eliminado';
  }

  @override
  String savedSubtitle(String type, String date) {
    return '$type · último uso $date';
  }

  @override
  String get savedRename => 'Cambiar nombre';

  @override
  String get savedDelete => 'Eliminar';

  @override
  String get savedNameHint => 'Nombre';

  @override
  String get savedNoSearches => 'Aún no hay búsquedas guardadas';

  @override
  String get savedNoFilters => 'Aún no hay filtros guardados';

  @override
  String get savedSearchesHint =>
      'Toca el icono de marcador mientras buscas para guardar la búsqueda.';

  @override
  String get savedFiltersHint =>
      'Toca el icono de marcador en el panel de filtros para guardar un filtro.';

  @override
  String get savedTypeSearch => 'Búsqueda en Discogs';

  @override
  String get savedTypeCollectionFilter => 'Filtro de colección';

  @override
  String get savedTypeWishlistFilter => 'Filtro de lista de deseos';

  @override
  String get onboardingWelcomeTitle => 'Bienvenido a Cratewise';

  @override
  String get onboardingConnectTitle => 'Conectar Discogs';

  @override
  String get onboardingImportTitle => 'Importar colección';

  @override
  String get onboardingWelcomeHeadline =>
      'Tu colección de discos, siempre a mano.';

  @override
  String get onboardingWelcomeBody =>
      'Cratewise guarda tu colección y tu lista de deseos de Discogs en el dispositivo, para consultar rápido lo que tienes, estés donde estés. En los siguientes pasos conectas tu cuenta de Discogs e importas tus datos.';

  @override
  String get onboardingStart => 'Empezar';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingImportBody =>
      'Importa tu colección y tu lista de deseos desde Discogs. Se descargan todos tus discos y se guardan en el dispositivo.';

  @override
  String get onboardingGoToImport => 'Ir a Importar y exportar';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get aboutTitle => 'Acerca de Cratewise';

  @override
  String get aboutLoading => 'Cargando…';

  @override
  String aboutVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get aboutLegalese =>
      'Software libre bajo la GNU GPL v3.0. Usa la API de Discogs. Sin relación con Discogs.';

  @override
  String get feedbackTitle => 'Enviar comentarios';

  @override
  String get feedbackSubtitle =>
      'Informa de un problema o comparte una idea por correo';

  @override
  String feedbackNoMailApp(String address) {
    return 'No se pudo abrir una app de correo. Escribe a $address.';
  }

  @override
  String get tokenBrowserFailed =>
      'No se pudo abrir el navegador. Visita discogs.com/settings/developers.';

  @override
  String get tokenInvalid =>
      'Token no reconocido. Revísalo e inténtalo de nuevo.';

  @override
  String get tokenNoInternet =>
      'Sin conexión a internet. Comprueba tu red e inténtalo de nuevo.';

  @override
  String get tokenSaveFailed =>
      'Token válido, pero no se pudo guardar. Inténtalo de nuevo.';

  @override
  String get tokenDiscogsUnreachable =>
      'No se pudo contactar con Discogs. Inténtalo más tarde.';

  @override
  String get tokenRemoveFailed =>
      'No se pudo eliminar el token. Inténtalo de nuevo.';

  @override
  String get tokenIntro =>
      'Conecta tu cuenta de Discogs con un token de acceso personal.';

  @override
  String tokenConnectedAs(String username) {
    return 'Conectado como @$username';
  }

  @override
  String get tokenDisconnect => 'Desconectar';

  @override
  String get tokenLabel => 'Token de acceso personal';

  @override
  String get tokenHint => 'Pega tu token aquí';

  @override
  String get tokenHelper => 'Los tokens de Discogs tienen 40 caracteres';

  @override
  String get tokenShow => 'Mostrar token';

  @override
  String get tokenHide => 'Ocultar token';

  @override
  String get tokenValidate => 'Validar token';

  @override
  String get tokenRemove => 'Eliminar token';

  @override
  String get tokenValidating => 'Validando…';

  @override
  String get tokenFindAt => 'Encuentra tu token en ';
}
