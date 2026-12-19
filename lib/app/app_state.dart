
import 'package:booktable/domain/models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


//  flow state manger

class FlowStateManger extends StateNotifier<FlowStateModel>{
  FlowStateManger():super(FlowStateModel(false, false, false));
  // loading state
  setLoading(){
    state=state.copyWith(isLoading:true, hasData:false, hasError:false);
  }
  // loading state
  setError(){
    state=state.copyWith(isLoading:false, hasData:false, hasError:true);
  }
// loading state
  setData(){
    state=state.copyWith(isLoading:false, hasData:true, hasError:false);
  }


}
final flowStateMangerProvider=StateNotifierProvider<FlowStateManger,FlowStateModel>((ref)=>FlowStateManger());
