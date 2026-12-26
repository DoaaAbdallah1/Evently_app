import 'package:evently_app/core/extensions/context_extension.dart';
import 'package:evently_app/core/widgets/custom_app_bar.dart';
import 'package:evently_app/features/main/data/models/event_categories.dart';
import 'package:evently_app/features/main/data/models/event_category_model.dart';
import 'package:evently_app/features/main/tabs/add_event/presentation/widgets/add_event_button.dart';
import 'package:evently_app/features/main/tabs/add_event/presentation/widgets/event_categories_list.dart';
import 'package:evently_app/features/main/tabs/add_event/presentation/widgets/event_category_image.dart';
import 'package:evently_app/features/main/tabs/add_event/presentation/widgets/event_date_time_fields.dart';
import 'package:evently_app/features/main/tabs/add_event/presentation/widgets/event_details_fields.dart';
import 'package:flutter/material.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  // ==================== Form Key ====================

  final _formKey = GlobalKey<FormState>();

  // ==================== Controllers ====================

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();

  // ==================== Focus Nodes ====================

  final _titleFocusNode = FocusNode();
  final _descriptionFocusNode = FocusNode();

  // ==================== Categories ====================

  final List<EventCategoryModel> _categories = EventCategories.categories
      .sublist(1);

  late final ValueNotifier<EventCategoryModel> _selectedCategoryNotifier;

  // ==================== Date & Time ====================

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  // ==================== Lifecycle ====================

  @override
  void initState() {
    super.initState();

    // Select the first available category.
    _selectedCategoryNotifier = ValueNotifier<EventCategoryModel>(
      _categories.first,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dateController.dispose();
    _timeController.dispose();

    _titleFocusNode.dispose();
    _descriptionFocusNode.dispose();

    _selectedCategoryNotifier.dispose();

    super.dispose();
  }

  // ==================== Category Selection ====================

  void _onCategorySelected(EventCategoryModel category) {
    if (_selectedCategoryNotifier.value.id == category.id) {
      return;
    }

    _selectedCategoryNotifier.value = category;
  }

  // ==================== Date Picker ====================

  Future<void> _selectDate() async {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? today,
      firstDate: today,
      lastDate: DateTime(now.year + 10),
    );

    if (pickedDate == null || !mounted) return;

    _selectedDate = pickedDate;

    _dateController.text = MaterialLocalizations.of(context)
        .formatMediumDate(pickedDate);
  }

  // ==================== Time Picker ====================

  Future<void> _selectTime() async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );

    if (pickedTime == null || !mounted) return;

    _selectedTime = pickedTime;

    _timeController.text = pickedTime.format(context);
  }

  // ==================== Validation ====================

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n.fieldRequired;
    }

    return null;
  }

  // ==================== Submit Event ====================

  void _addEvent() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedDate == null || _selectedTime == null) {
      return;
    }

    final eventDateTime = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );

    final selectedCategory = _selectedCategoryNotifier.value;

    // Prepare the event data for the data layer.
    final eventData = {
      'categoryId': selectedCategory.id,
      'title': _titleController.text.trim(),
      'description': _descriptionController.text.trim(),
      'dateTime': eventDateTime,
    };

    debugPrint(eventData.toString());

    // Connect this action to your Cubit or Provider
    // when implementing the event persistence layer.
  }

  // ==================== Build ====================

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      resizeToAvoidBottomInset: true,

      // ==================== App Bar ====================
      appBar: CustomAppBar(title: context.l10n.addEvent,),

      // ==================== Body ====================
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding:  EdgeInsetsDirectional.all(context.width * 0.05),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: context.height * 0.03,
              children: [
                // ==================== Category Section ====================

                ValueListenableBuilder<EventCategoryModel>(
                  valueListenable: _selectedCategoryNotifier,
                  builder: (context, selectedCategory, _) {
                    return Column(
                      spacing: context.height * 0.03,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Selected category image
                        EventCategoryImage(category: selectedCategory),

                        

                        // Categories list
                        EventCategoriesList(
                          categories: _categories,
                          selectedCategoryId: selectedCategory.id,
                          onCategorySelected: _onCategorySelected,
                        ),
                      ],
                    );
                  },
                ),

                

                // ==================== Event Details ====================
                EventDetailsFields(
                  titleController: _titleController,
                  descriptionController: _descriptionController,
                  titleFocusNode: _titleFocusNode,
                  descriptionFocusNode: _descriptionFocusNode,
                  validator: _requiredValidator,
                ),

              
                // ==================== Event Date & Time ====================
                EventDateTimeFields(
                  dateController: _dateController,
                  timeController: _timeController,
                  onDateTap: _selectDate,
                  onTimeTap: _selectTime,
                  validator: _requiredValidator,
                ),

                

                // ==================== Submit Button ====================
                AddEventButton(onPressed: _addEvent),

                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
