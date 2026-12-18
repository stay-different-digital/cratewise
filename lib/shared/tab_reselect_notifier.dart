import 'package:flutter/foundation.dart';

/// Incremented when the Search tab is tapped while it is already the selected
/// tab (US-139). The search screen listens and, if it is on top of its tab,
/// clears the search box for a fresh search.
final searchTabReselectedNotifier = ValueNotifier<int>(0);

/// Incremented by the ⌘F / Ctrl+F keyboard shortcut (US-122). The search
/// screen listens and moves keyboard focus to its search box.
final searchFocusRequestedNotifier = ValueNotifier<int>(0);

/// The search term shared by Search, Collection and Wishlist (US-182). Each
/// screen mirrors it into its own search box; not persisted across launches.
final sharedSearchTerm = ValueNotifier<String>('');
