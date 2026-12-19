
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models.dart';

class BookTableViewModel extends StateNotifier<BookTableModelState> implements BookTableViewModelInputs
{
  final Ref ref;

  BookTableViewModel(this.ref):super(const BookTableModelState());
}
abstract class  BookTableViewModelInputs{}
final splashViewProvider=StateNotifierProvider<BookTableViewModel,BookTableModelState>((ref)=>BookTableViewModel(ref));