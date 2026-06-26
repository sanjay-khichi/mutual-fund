import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/search/view_model/search_view_model.dart';
import 'package:mf_flutter/presentation/utils/utils.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SearchBarUi extends StatefulWidget {
  SearchBarUi({super.key, required this.subTitle, required this.value});
  final String subTitle;
  final SearchFilterVM value;

  @override
  State<SearchBarUi> createState() => _SearchBarUiState();
}

class _SearchBarUiState extends State<SearchBarUi> {
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  commonBack(key: ValueKey("back_key"), isLastScreen: true),
                  SizedBox(height: (widget.subTitle == '') ? 44 : 24),
                  Text(
                      AppLocalizations.of(context)!.search,
                      style: textTheme().titleLarge?.copyWith(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: setColor(light: lightTextColor, dark: darkTextColor))),
                  const SizedBox(height: 5),
                ],
              ),
            ),
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  width: 100,
                  height: size.width / 2.5,
                  decoration: BoxDecoration(
                      color: warningActionColor,
                      borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(30))),
                ),
                Positioned(
                    right: size.width / 9,
                    bottom: 15,
                    child: Image.asset(Assets.packages_mf_flutter_icons_search_big_png,
                        height: size.height * 0.11))
              ],
            )
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
          child: TextFormField(
            key: const ValueKey("search_text_field"),
            controller: widget.value.controller,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9@&_+\(\)\/\*\:;"\,\.\- ]'))
            ],
            cursorColor: setColor(light: lightPrimary, dark: darkPrimary),
            onChanged: (val) {
              final oldValue = widget.value.controller.value.text;
              final oldSelection = widget.value.controller.selection.baseOffset;

              final diff = oldValue.length - val.length;
              final newSelection = oldSelection - diff;

              widget.value.controller.value = TextEditingValue(
                text: val,
                selection: TextSelection.collapsed(offset: newSelection),
              );

              if (val.isEmpty) {
                widget.value.clearAll();
                widget.value.searchReset();
              } else {
                widget.value.searchButtonPressed();
                widget.value.subject.add(val);
              }
              setState(() {});
            },
            onFieldSubmitted: (s) {
              if (s.isEmpty) commonSnackBar(AppLocalizations.of(context)!.search_is_empty);
            },
            focusNode: _focusNode,
            onTapOutside: (event) => _focusNode.unfocus(),
            decoration: InputDecoration(
              fillColor: setColor(light: lightFillBackground, dark: darkFillBackground),
              filled: true,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: setColor(light: lightPrimary, dark: darkPrimary),
                  width: 1,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              hintText: _focusNode.hasFocus ? '' : AppLocalizations.of(context)!.search_mutual_funds,
              hintStyle: textTheme().bodyMedium?.copyWith(
                color: setColor(light: lightInActiveColor, dark: darkInActiveColor),
                fontWeight: FontWeight.w400,
                fontSize: 14.sp,
              ),
              prefixIcon: Container(
                padding: const EdgeInsets.all(15),
                width: 16,
                child: Image.asset(
                  Assets.packages_mf_flutter_icons_search_png,
                  color: setColor(
                    light: lightPrimaryIconColor,
                    dark: darkPrimaryIconColor,
                  ),
                ),
              ),
              suffixIcon: widget.value.controller.text.isEmpty
                  ? const SizedBox.shrink()
                  : IconButton(
                key: ValueKey("clear_button"),
                icon: SvgPicture.asset(
                  Assets.packages_mf_flutter_icons_mutual_funds_close_svg,
                  colorFilter: ColorFilter.mode(
                    setColor(
                      light: lightPrimaryIconColor,
                      dark: darkPrimaryIconColor,
                    ),
                    BlendMode.srcIn,
                  ),
                ),
                onPressed: () {
                  widget.value.controller.text = '';
                  widget.value.clearAll();
                  widget.value.searchReset();
                },
              ),
            ),
          ),

        )
      ],
    );
  }
}
