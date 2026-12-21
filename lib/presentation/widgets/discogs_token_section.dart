import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../application/services/discogs_connection_service.dart';
import '../../shared/errors/app_error.dart';
import '../../app/localization_delegates.dart';

const _developerSettingsUrl = 'discogs.com/settings/developers';

enum _ConnectionState { idle, loading, connected, failure }

class DiscogsTokenSection extends StatefulWidget {
  const DiscogsTokenSection({
    super.key,
    this.connectionService,
    this.urlLauncher,
    this.onConnected,
  });

  final DiscogsConnectionService? connectionService;

  /// Injected only for testing. Production code passes null and uses
  /// url_launcher's [launchUrl] directly.
  final Future<bool> Function(Uri uri)? urlLauncher;

  /// Called after a token is successfully validated and saved.
  final VoidCallback? onConnected;

  @override
  State<DiscogsTokenSection> createState() => _DiscogsTokenSectionState();
}

class _DiscogsTokenSectionState extends State<DiscogsTokenSection> {
  final _controller = TextEditingController();
  bool _obscureToken = true;
  _ConnectionState _status = _ConnectionState.idle;
  String? _connectedUsername;
  String? _errorMessage;

  late final _service = widget.connectionService ?? DiscogsConnectionService();

  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadStatus() async {
    final status = await _service.loadStatus();
    if (!mounted) return;
    if (status.isConnected) {
      setState(() {
        _status = _ConnectionState.connected;
        _connectedUsername = status.username;
      });
    }
  }

  Future<void> _launchTokenSetupUrl() async {
    final uri = Uri.parse('https://$_developerSettingsUrl');
    bool launched;
    try {
      if (widget.urlLauncher != null) {
        launched = await widget.urlLauncher!(uri);
      } else {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        launched = true;
      }
    } catch (_) {
      launched = false;
    }
    if (!launched && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.tokenBrowserFailed)));
    }
  }

  Future<void> _connect() async {
    final token = _controller.text;
    if (token.isEmpty) return;

    setState(() {
      _status = _ConnectionState.loading;
      _errorMessage = null;
    });

    try {
      final username = await _service.connect(token);
      if (!mounted) return;
      _controller.clear();
      setState(() {
        _status = _ConnectionState.connected;
        _connectedUsername = username;
      });
      widget.onConnected?.call();
    } on InvalidTokenError {
      if (!mounted) return;
      setState(() {
        _status = _ConnectionState.failure;
        _errorMessage = context.l10n.tokenInvalid;
      });
    } on RateLimitedError {
      if (!mounted) return;
      setState(() {
        _status = _ConnectionState.failure;
        _errorMessage = context.l10n.searchErrorRateLimited;
      });
    } on NetworkError {
      if (!mounted) return;
      setState(() {
        _status = _ConnectionState.failure;
        _errorMessage = context.l10n.tokenNoInternet;
      });
    } on StorageError {
      if (!mounted) return;
      setState(() {
        _status = _ConnectionState.failure;
        _errorMessage = context.l10n.tokenSaveFailed;
      });
    } on AppError {
      if (!mounted) return;
      setState(() {
        _status = _ConnectionState.failure;
        _errorMessage = context.l10n.tokenDiscogsUnreachable;
      });
    }
  }

  Future<void> _disconnect() async {
    try {
      await _service.disconnect();
      if (!mounted) return;
      setState(() {
        _status = _ConnectionState.idle;
        _connectedUsername = null;
        _errorMessage = null;
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.tokenRemoveFailed)));
    }
  }

  void _clearToken() {
    _controller.clear();
    setState(() {
      _status = _ConnectionState.idle;
      _connectedUsername = null;
      _errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Discogs', style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(
          context.l10n.tokenIntro,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        if (_status == _ConnectionState.connected) ...[
          _ConnectedTokenDisplay(theme: theme),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.check_circle_outline,
                size: 18,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.l10n.tokenConnectedAs(_connectedUsername ?? ''),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: _disconnect,
            child: Text(context.l10n.tokenDisconnect),
          ),
        ] else ...[
          TextField(
            controller: _controller,
            obscureText: _obscureToken,
            autocorrect: false,
            enableSuggestions: false,
            keyboardType: TextInputType.visiblePassword,
            maxLength: 40,
            maxLengthEnforcement: MaxLengthEnforcement.none,
            decoration: InputDecoration(
              labelText: context.l10n.tokenLabel,
              hintText: context.l10n.tokenHint,
              helperText: context.l10n.tokenHelper,
              helperMaxLines: 3,
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureToken ? Icons.visibility_off : Icons.visibility,
                ),
                tooltip: _obscureToken
                    ? context.l10n.tokenShow
                    : context.l10n.tokenHide,
                onPressed: () => setState(() => _obscureToken = !_obscureToken),
              ),
            ),
          ),
          const SizedBox(height: 4),
          _HelpLink(onTap: _launchTokenSetupUrl),
          const SizedBox(height: 8),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) {
              final hasText = value.text.isNotEmpty;
              final isLoading = _status == _ConnectionState.loading;
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.tonal(
                    onPressed: hasText && !isLoading ? _connect : null,
                    child: Text(context.l10n.tokenValidate),
                  ),
                  OutlinedButton(
                    onPressed: hasText && !isLoading ? _clearToken : null,
                    child: Text(context.l10n.tokenRemove),
                  ),
                ],
              );
            },
          ),
          if (_status == _ConnectionState.loading) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  context.l10n.tokenValidating,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ],
          if (_status == _ConnectionState.failure && _errorMessage != null) ...[
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 18,
                  color: theme.colorScheme.error,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _errorMessage!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ],
    );
  }
}

class _HelpLink extends StatelessWidget {
  const _HelpLink({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Semantics(
        link: true,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text.rich(
              TextSpan(
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                children: [
                  TextSpan(text: context.l10n.tokenFindAt),
                  TextSpan(
                    text: 'discogs.com/settings/developers',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ConnectedTokenDisplay extends StatelessWidget {
  const _ConnectedTokenDisplay({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outline),
        borderRadius: BorderRadius.circular(4),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      child: Row(
        children: [
          Icon(
            Icons.lock_outline,
            size: 20,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.tokenLabel,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text('••••••••••••••••', style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
