import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:souq_elbalad/class/appcolor.dart';



class AppTextField extends StatefulWidget {
  final String? Function(String?)? validator;
  final TextEditingController? textEditingController;
  final TextEditingController textEditingControllerid;
  final String title;
  final String hint;
  final void Function()? onEditingComplete;
  final void Function(List<SelectedListItem>)? onSelected;
  final List<SelectedListItem> data;

  const AppTextField({
    required this.textEditingController,
    required this.title,
    required this.hint,
    super.key,
    required this.data,
    required this.textEditingControllerid,
    this.onEditingComplete,
    this.onSelected,
    this.validator,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  void onTextFieldTap() {
    DropDownState(
      DropDown(
        isDismissible: true,
        bottomSheetTitle: Text(
          widget.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20.0,
          ),
        ),
        submitButtonChild: const Text(
          'Done',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        maxSelectedItems: 3,
        clearButtonChild: const Text(
          'Clear',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        data: widget.data,
        onSelected: widget.onSelected,
      ),
    ).showModal(context);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          keyboardType: TextInputType.none,
          validator: widget.validator,
          onEditingComplete: widget.onEditingComplete,
          controller: widget.textEditingController,
          cursorColor: Colors.black,
          onTap: () {
            FocusScope.of(context).unfocus();
            onTextFieldTap();
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Color.fromARGB(255, 247, 245, 241),
            contentPadding:
                const EdgeInsets.only(left: 8, bottom: 0, top: 0, right: 15),
            labelText: widget.hint,
            labelStyle: const TextStyle(fontSize: 18, color: Colors.grey),
            focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Appcolor.scondcolor),
                borderRadius: BorderRadius.circular(10)),
            enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(10)),
            errorBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.red),
                borderRadius: BorderRadius.circular(10)),
            border: const OutlineInputBorder(
              borderSide: BorderSide(
                  width: 1,
                  style: BorderStyle.none,
                  color: Appcolor.scondcolor),
              borderRadius: BorderRadius.all(
                Radius.circular(8.0),
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 15,
        )
      ],
    );
  }
}
