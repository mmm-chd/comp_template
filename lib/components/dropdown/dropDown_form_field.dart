import 'package:comp_template/components/dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';

class DropdownFormField<T> extends FormField<T> {
  DropdownFormField({
    super.key,
    required T? value,
    required List<T> items,
    required String hint,
    required ValueChanged<T> onChanged,
    required String Function(T) itemLabel,
    bool Function(T a, T b)? compareFn,
    String? helperText,
    super.validator,
  }) : super(
         initialValue: value,
         builder: (FormFieldState<T> state) {
           return CustomDropdown<T>(
             value: state.value,
             items: items,
             hint: hint,
             itemLabel: itemLabel,
             compareFn: compareFn,
             helperText: state.hasError ? null : helperText,
             errorText: state.errorText,
             errorStyle: TextStyle(color: Colors.red),
             errorOutline: Colors.red,
             onChanged: (T newValue) {
               state.didChange(newValue);
               onChanged(newValue);
             },
           );
         },
       );
}
