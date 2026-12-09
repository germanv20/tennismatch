import 'package:flutter/material.dart';
import 'package:tennismatch/gen_l10n/app_localizations.dart';

import '../utils/city_catalog.dart';

/// Type-to-search city field for the profile forms. Suggests cities of
/// [countryCode] as the user types; when the typed city is not listed, the
/// last suggestion is "Use "X" anyway" and the text is kept as typed (it is
/// then reported for the owner's review, see [CityCatalog.reportCustomCity]).
///
/// The parent reads the text through [onChanged] and decides what to store
/// with [CityCatalog.resolve]. Changing [countryCode] clears the field, since
/// a city from the previous country no longer belongs with it.
class CityField extends StatefulWidget {
  final String? countryCode;
  final String initialText;
  final InputDecoration decoration;
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String>? validator;

  const CityField({
    super.key,
    required this.countryCode,
    required this.initialText,
    required this.decoration,
    required this.onChanged,
    this.validator,
  });

  @override
  State<CityField> createState() => _CityFieldState();
}

class _CityFieldState extends State<CityField> {
  static const String _customMarker = '\u0000custom';

  late final TextEditingController _controller;
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialText);
    CityCatalog.load(widget.countryCode).then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void didUpdateWidget(CityField old) {
    super.didUpdateWidget(old);
    if (old.countryCode != widget.countryCode) {
      _controller.clear();
      widget.onChanged('');
      CityCatalog.load(widget.countryCode).then((_) {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  Iterable<String> _options(TextEditingValue value) {
    final text = value.text.trim();
    if (text.isEmpty) return const [];
    final matches = CityCatalog.search(widget.countryCode, text);
    final exact = CityCatalog.canonical(widget.countryCode, text) != null;
    return [
      ...matches,
      if (!exact && text.length >= 2) _customMarker,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return LayoutBuilder(
      builder: (context, constraints) => RawAutocomplete<String>(
        textEditingController: _controller,
        focusNode: _focus,
        optionsBuilder: _options,
        displayStringForOption: (o) => o == _customMarker ? _controller.text : o,
        onSelected: (o) {
          if (o != _customMarker) widget.onChanged(o);
          _focus.unfocus();
        },
        fieldViewBuilder: (context, controller, focusNode, onSubmitted) {
          return TextFormField(
            controller: controller,
            focusNode: focusNode,
            textCapitalization: TextCapitalization.words,
            decoration: widget.decoration.copyWith(
              hintText: widget.decoration.hintText ?? loc.cityHint,
            ),
            onChanged: widget.onChanged,
            validator: widget.validator,
          );
        },
        optionsViewBuilder: (context, onSelected, options) {
          return Align(
            alignment: Alignment.topLeft,
            child: Material(
              elevation: 4,
              borderRadius: BorderRadius.circular(8),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: 240,
                  maxWidth: constraints.maxWidth,
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (context, i) {
                    final o = options.elementAt(i);
                    final isCustom = o == _customMarker;
                    return ListTile(
                      dense: true,
                      leading: Icon(
                        isCustom ? Icons.add_location_alt_outlined : Icons.location_city,
                        size: 20,
                      ),
                      title: Text(
                        isCustom ? loc.cityUseAnyway(_controller.text.trim()) : o,
                        style: isCustom
                            ? const TextStyle(fontStyle: FontStyle.italic)
                            : null,
                      ),
                      onTap: () => onSelected(o),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
