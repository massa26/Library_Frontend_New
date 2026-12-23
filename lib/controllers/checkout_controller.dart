import 'package:get/get.dart';

import '../models/address.dart';
import '../services/library_service.dart';
import 'async_controller.dart';

class CheckoutController extends AsyncController {
  CheckoutController(this._service);

  final LibraryService _service;

  final address = Rxn<Address>();

  @override
  Future<void> fetch() async => address.value = await _service.getAddress();
}
