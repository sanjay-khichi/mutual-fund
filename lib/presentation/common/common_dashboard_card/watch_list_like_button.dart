import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/screens/mutual_funds/view_model/watch_list_vm.dart';
import 'package:mf_flutter/presentation/utils/navigation_service.dart';
import 'package:provider/provider.dart';

class WatchListButton extends StatefulWidget {
  const WatchListButton({super.key, this.id});
  final String? id;
  @override
  State<WatchListButton> createState() => _WatchListButtonState();
}

class _WatchListButtonState extends State<WatchListButton> {
  final watchListVM =
      Provider.of<WatchListVM>(NavigationService.navigatorKey.currentState!.context, listen: false);
  @override
  Widget build(BuildContext context) {
    return Consumer<WatchListVM>(
      builder: (context, value, child) {
        return InkWell(
          onTap: () {
            watchListVM.addRemoveWatchList(widget.id!);
          },
          child: SvgPicture.asset(
            value.isWatchList(widget.id!)
                ? Assets.packages_mf_flutter_icons_mutual_funds_like_fill_svg
                : Assets.packages_mf_flutter_icons_mutual_funds_like_svg,
            colorFilter: ColorFilter.mode(
                value.isWatchList(widget.id!)
                    ? setColor(light: lightAquaPrimaryIconColor, dark: darkAquaPrimaryIconColor)
                    : setColor(light: darkFillBackground, dark: lightFillBackground),
                BlendMode.srcIn),
            height: 16,
            width: 16,
          ),
        );
      },
    );
  }
}
