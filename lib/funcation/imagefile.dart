

import 'package:file_picker/file_picker.dart';

fileUploadImage() async {
  FilePickerResult? result;

  try {
    result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );
  } catch (e) {
    print(e);
  }

  if (result != null) {
    try {
      return result.files.first;
    } catch (e) {
      print(e);
    }
  }
}
