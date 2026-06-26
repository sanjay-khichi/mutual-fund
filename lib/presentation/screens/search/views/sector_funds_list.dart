import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_response/common_response.dart';
import 'package:mf_flutter/presentation/common/snackbar/snackbar.dart';
import 'package:mf_flutter/presentation/screens/search/view_model/search_view_model.dart';
import 'package:mf_flutter/presentation/common/strings.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/search/widgets/search_appbar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SectorFundList extends StatefulWidget {
  const SectorFundList({super.key, required this.value});
  final SearchFilterVM value;
  @override
  State<SectorFundList> createState() => _SectorFundListState();
}

class _SectorFundListState extends State<SectorFundList> {
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CommonResponse(
      responseData: widget.value.getPopularFundsList,
      child: Column(
        children: [
          SearchAppBar(),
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
              onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
              decoration: InputDecoration(
                fillColor: setColor(light: lightFillBackground, dark: darkFillBackground),
                filled: true,
                enabledBorder:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide:
                        BorderSide(color: setColor(light: lightPrimary, dark: darkPrimary), width: 1)),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
                hintText: _focusNode.hasFocus ? '' : AppLocalizations.of(context)!.search_mutual_funds,
                hintStyle: textTheme().bodyMedium?.copyWith(
                    color: setColor(light: lightInActiveColor, dark: darkInActiveColor),
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp),
                prefixIcon: Container(
                    padding: const EdgeInsets.all(15),
                    width: 16,
                    child: Image.asset(Assets.packages_mf_flutter_icons_search_png,
                        color: setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor))),
                suffixIcon: widget.value.controller.text.isEmpty
                    ? const SizedBox.shrink()
                    : IconButton(
                        key: ValueKey("clear_button"),
                        icon: SvgPicture.asset(
                          Assets.packages_mf_flutter_icons_mutual_funds_close_svg,
                          colorFilter: ColorFilter.mode(
                              setColor(light: lightPrimaryIconColor, dark: darkPrimaryIconColor),
                              BlendMode.srcIn),
                        ),
                        onPressed: () {
                          widget.value.controller.text = '';
                          widget.value.clearAll();
                          widget.value.searchReset();
                        },
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
