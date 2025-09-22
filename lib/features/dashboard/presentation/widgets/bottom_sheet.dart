// // bottom_sheet.dart
// import 'package:flutter/material.dart';
// import 'package:mis/core/theme/app_colors.dart';

// class BottomSheetWidget extends StatelessWidget {
//   final int selectedFilterIndex;
//   final Function(int) onFilterSelected;

//   BottomSheetWidget({
//     super.key,
//     required this.selectedFilterIndex,
//     required this.onFilterSelected,
//   });

//   final List<String> servicesArray = [
//     'Select a Day',
//     'Select Date Range',
//     'Compare by Months',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: AppColors.white,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const SizedBox(height: 5),
//           ListView.builder(
//             itemCount: servicesArray.length,
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemBuilder: (context, index) {
//               final isSelected = selectedFilterIndex == index;
//               return InkWell(
//                 onTap: () {
//                   onFilterSelected(index);
//                 },
//                 child: Container(
//                   height: 56,
//                   color: isSelected ? AppColors.grey : null,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       isSelected
//                           ? Container(width: 5, color: AppColors.primaryColor)
//                           : const SizedBox(),
//                       SizedBox(width: isSelected ? 15 : 20),
//                       Text(
//                         servicesArray[index],
//                         style:
//                             isSelected
//                                 ? const TextStyle(
//                                   fontSize: 16.0,
//                                   fontWeight: FontWeight.w600,
//                                   color: AppColors.textColor,
//                                 )
//                                 : const TextStyle(
//                                   fontSize: 15,
//                                   fontWeight: FontWeight.normal,
//                                   color: AppColors.textColor,
//                                 ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:mis/core/theme/app_colors.dart';

class BottomSheetWidget extends StatelessWidget {
  final int selectedFilterIndex;
  final Function(int) onFilterSelected;

  BottomSheetWidget({
    super.key,
    required this.selectedFilterIndex,
    required this.onFilterSelected,
  });

  final List<String> servicesArray = [
    'Select a Day',
    'Select Date Range',
    'Compare by Months',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Container(
              height: 5,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          ListView.builder(
            itemCount: servicesArray.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final isSelected = selectedFilterIndex == index;
              return InkWell(
                onTap: () {
                  onFilterSelected(index);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 16.0,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.blue.shade50 : null,
                  ),
                  child: Text(
                    servicesArray[index],
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: AppColors.textColor,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
