import 'package:crm_leads/model/lead_model.dart' show LeadModel;


abstract class LeadState {}

class LeadInitial extends LeadState {}
class LeadLoading extends LeadState {}

class LeadLoaded extends LeadState {
  final List<LeadModel> leads;
  final bool isOffline;
  LeadLoaded(this.leads, {this.isOffline = false});
}

class LeadError extends LeadState {
  final String message;
  LeadError(this.message);
}