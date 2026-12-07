import 'package:flutter/material.dart';

class DraggableContainerDelegate extends SliverPersistentHeaderDelegate {
  DraggableContainerDelegate({
    this.children,
    this.maxExtent = 20,
    this.minExtent = 20,
  });
  final List<Widget>? children;

  @override
  double maxExtent;

  @override
  double minExtent;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(
      color: Colors.blueGrey,
      child: Align(
        alignment: Alignment.topCenter,
        child: children == null
            ? _draggableLine(context)
            : Column(children: [_draggableLine(context), ...children!]),
      ),
    );
  }

  Container _draggableLine(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      width: 50,
      height: 5,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
