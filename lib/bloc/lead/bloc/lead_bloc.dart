import 'package:crm_leads/bloc/lead/bloc/lead_event.dart';
import 'package:crm_leads/bloc/lead/bloc/lead_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:crm_leads/services/api_service.dart';



class LeadBloc extends Bloc<LeadEvent, LeadState> {
  LeadBloc() : super(LeadInitial()) {
    on<FetchLeads>(_onFetch);
  }

  Future<void> _onFetch(FetchLeads event, Emitter<LeadState> emit) async {
    emit(LeadLoading());
    try {
      final leads = await ApiService.getLeads(event.token);
      emit(LeadLoaded(leads));
    } catch (e) {
      emit(LeadError(e.toString().replaceAll('Exception: ', '')));
    }
  }
}