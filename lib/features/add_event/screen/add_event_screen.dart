import 'package:evently_app/core/fonts/font_weights.dart';
import 'package:evently_app/core/model/category_model.dart';
import 'package:evently_app/core/shared_widgets/container_item/container_item.dart';
import 'package:evently_app/core/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../core/model/event_model.dart';
import '../../../core/providers/event_provider.dart';
import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/shared_widgets/category_item/custom_category_items.dart';
import '../../../core/shared_widgets/custom_elevated_button/custom_elevated_button.dart';
import '../../../core/shared_widgets/custom_text_form_field/custom_text_form_field.dart';
import '../../../core/size/app_size.dart';
import '../../../core/utils/firebase_utils.dart';
import '../widgets/choose_row.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  int selectedCategoryId = 1;

  String eventTitle = '';
  String eventDescription = '';

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  bool showDateError = false;
  bool showTimeError = false;

  bool isLoading = false;

  //todo: Flutter Toast:
  void showMessage({
    required String message,
    Color? backgroundColor,
    Color? textColor,
    ToastGravity? gravity,
    Toast? length,
  }) {
    Fluttertoast.showToast(
      msg: message,
      backgroundColor: backgroundColor ?? context.colorScheme.primary,
      textColor: textColor ?? context.colorScheme.onPrimary,
      gravity: gravity ?? ToastGravity.BOTTOM,
      toastLength: length ?? Toast.LENGTH_SHORT,
    );
  }

  void addEvent() async {
    final isFromValid = _formKey.currentState!.validate();
    final dateIsMissing = selectedDate == null;
    final timeIsMissing = selectedTime == null;
    setState(() {
      showDateError = dateIsMissing;
      showTimeError = timeIsMissing;
    });

    if (!isFromValid || dateIsMissing || timeIsMissing) return;
    if (isLoading) return;

    final currentUser = context.read<UserProvider>().currentUser;

    if (currentUser?.id == null) {
      debugPrint('Error: No logged-in user found');
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      var themeProvider = context.read<ThemeProvider>();
      final categories = CategoryModel.getCategories(context.localization);
      final selectedCategory = categories.firstWhere(
        (category) => category.id == selectedCategoryId,
      );
      final eventImage = selectedCategory.getCategoryImage(
        themeProvider.isDarkMode,
      );
      final event = EventModel(
        eventId: null,
        userId: currentUser!.id,
        title: eventTitle.trim(),
        description: eventDescription.trim(),
        categoryId: selectedCategoryId,
        image: eventImage,
        date: selectedDate,
        time: selectedTime,
      );
      await FirebaseUtils.addEventInFirestore(event);

      if (!mounted) return;
      context.read<EventProvider>().addEvent(event);

      showMessage(message: 'Event added successfully');

      Navigator.pop(context);
    } catch (e) {
      debugPrint('Add Event Error: $e');
      showMessage(
        message: 'Failed to add event. Please try again.',
        backgroundColor: context.colorScheme.error,
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
        showDateError = false;
      });
    }
  }

  Future<void> selectTime() async {
    final colors = context.colorScheme;

    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: context.appTheme.copyWith(
            timePickerTheme: TimePickerThemeData(
              dayPeriodColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return colors.primary;
                }
                return colors.surfaceContainerHigh;
              }),

              dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return colors.onPrimary;
                }
                return colors.onSurface;
              }),
              dayPeriodBorderSide: BorderSide(
                color: colors.outlineVariant,
                width: 1.5,
              ),
              hourMinuteColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return colors.primary;
                }
                return context.appTheme.scaffoldBackgroundColor;
              }),
              hourMinuteShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: colors.outlineVariant, width: 1.5),
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime != null) {
      setState(() {
        selectedTime = pickedTime;
        showTimeError = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var colors = context.colorScheme;
    var textTheme = context.textTheme;
    var localizations = context.localization;
    var width = context.width;
    var height = context.height;

    var themeProvider = context.watch<ThemeProvider>();
    var localProvider = context.watch<LocaleProvider>();

    final List<CategoryModel> categories = CategoryModel.getCategories(
      localizations,
    );
    final selectedCategory = categories.firstWhere(
      (category) => category.id == selectedCategoryId,
    );
    final eventImage = selectedCategory.getCategoryImage(
      themeProvider.isDarkMode,
    );

    return Scaffold(
      appBar: buildCustomAppBar(
        leadingWidget: Padding(
          padding: const EdgeInsetsDirectional.only(start: 16, top: 16),
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: IconButton.styleFrom(
              backgroundColor: colors.surfaceContainerHigh,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(color: colors.outlineVariant, width: 1),
              ),
              padding: EdgeInsets.zero,
            ),
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20,
              color: themeProvider.isDarkMode
                  ? colors.onPrimary
                  : colors.primary,
            ),
          ),
        ),
        titleWidget: Text(localizations.addEvent, style: textTheme.titleMedium),
        context: context,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: height * 0.016,
                children: [
                  ContainerItem(
                    height: height * 0.25,
                    verticalPadding: height * 0.01,
                    image: DecorationImage(
                      image: AssetImage(eventImage),
                      fit: BoxFit.fill,
                    ),
                    radius: 24,
                    borderWidth: 1,
                  ),
                  SizedBox(
                    height: height * 0.05,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: categories.length,
                      separatorBuilder: (context, index) {
                        return SizedBox(width: width * 0.02);
                      },
                      itemBuilder: (context, index) {
                        return CustomCategoryItem(
                          category: categories[index],
                          isSelected:
                              categories[index].id == selectedCategoryId,
                          onTap: () {
                            setState(() {
                              selectedCategoryId = categories[index].id;
                            });
                          },
                        );
                      },
                    ),
                  ),
                  Text(
                    localizations.title,
                    style: textTheme.bodyLarge!.copyWith(fontSize: 16),
                  ),
                  CustomTextFormField(
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return "Please Enter Event Title";
                      }
                      return null;
                    },
                    onChanged: (text) {
                      eventTitle = text;
                    },
                    autovalidateMode: AutovalidateMode.onUserInteractionIfError,
                    hintText: localizations.eventTitle,
                    fillColor: colors.surface,
                    focusedBorderColor: colors.primary,
                    hintStyle: textTheme.bodyMedium!.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeightHelper.regular,
                    ),
                    borderColor: colors.outlineVariant,
                  ),
                  Text(
                    localizations.description,
                    style: textTheme.bodyLarge!.copyWith(fontSize: 16),
                  ),
                  CustomTextFormField(
                    onChanged: (text) {
                      eventDescription = text;
                    },
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return "Please Enter Event Description";
                      }
                      return null;
                    },
                    autovalidateMode: AutovalidateMode.onUserInteractionIfError,
                    hintText: "${localizations.eventDescription} ...",
                    fillColor: colors.surface,
                    focusedBorderColor: colors.primary,
                    hintStyle: textTheme.bodyMedium!.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeightHelper.regular,
                    ),
                    borderColor: colors.outlineVariant,
                    maxLines: 7,
                  ),
                  ChooseRow(
                    icon: Icons.calendar_month_outlined,
                    eventText: localizations.eventDate,
                    chooseText: selectedDate == null
                        ? localizations.chooseDate
                        : DateFormat(
                            'MMM dd, yyyy',
                            localProvider.languageCode,
                          ).format(selectedDate!),
                    textOnPressed: selectDate,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 35),
                    child: Visibility(
                      visible: showDateError,
                      child: Text(
                        'Please Enter Event Date',
                        style: textTheme.bodySmall!.copyWith(
                          color: colors.error,
                        ),
                      ),
                    ),
                  ),
                  ChooseRow(
                    icon: Icons.watch_later_outlined,
                    eventText: localizations.eventTime,
                    chooseText: selectedTime == null
                        ? localizations.chooseTime
                        : selectedTime!.format(context),
                    textOnPressed: selectTime,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 35),
                    child: Visibility(
                      visible: showTimeError,
                      child: Text(
                        'Please Enter Event Time',
                        style: textTheme.bodySmall!.copyWith(
                          color: colors.error,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  CustomElevatedButton(
                    text: localizations.addEvent,
                    onButtonPressed: isLoading ? null : addEvent,
                    height: height,
                    colorTheme: colors,
                    textTheme: textTheme,
                    radius: 16,
                    isLoading: isLoading,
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
