

import 'package:souq_elbalad/funcation/statesrequest.dart';

handlingdata(response) {
  if (response is Statesrequest) {
    return response;
  } else {
    return Statesrequest.success;
  }
}
