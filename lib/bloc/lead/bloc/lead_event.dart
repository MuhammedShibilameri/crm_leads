abstract class LeadEvent {}

class FetchLeads extends LeadEvent {
  final String token;
  FetchLeads(this.token);
}