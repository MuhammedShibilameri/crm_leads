// import 'package:crm_leads/bloc/lead/bloc/lead_bloc.dart' show LeadBloc;
// import 'package:crm_leads/bloc/lead/bloc/lead_state.dart' show LeadState, LeadLoading, LeadLoaded, LeadError;
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:url_launcher/url_launcher.dart';
// // import 'package:crm_leads/bloc/lead/lead_bloc.dart';
// import 'package:crm_leads/bloc/lead/lead_event.dart';
// // import 'package:crm_leads/bloc/lead/lead_state.dart';
// // import 'package:crm_leads/models/lead_model.dart';

// class LeadListScreen extends StatefulWidget {
//   final String token;
//   const LeadListScreen({super.key, required this.token});

//   @override
//   State<LeadListScreen> createState() => _LeadListScreenState();
// }

// class _LeadListScreenState extends State<LeadListScreen> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<LeadBloc>().add(FetchLeads(widget.token));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Row(
//           children: [
//             Icon(Icons.menu, size: 20),
//             SizedBox(width: 8),
//             Text('Lead List',
//                 style: TextStyle(fontWeight: FontWeight.bold)),
//           ],
//         ),
//         actions: [
//           IconButton(
//               icon: const Icon(Icons.notifications_none), onPressed: () {})
//         ],
//       ),
//       body: BlocBuilder<LeadBloc, LeadState>(
//         builder: (context, state) {
//           if (state is LeadLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (state is LeadLoaded) {
//             return Column(
//               children: [
//                 if (state.isOffline)
//                   Container(
//                     color: Colors.orange.shade100,
//                     padding: const EdgeInsets.all(8),
//                     child: const Row(
//                       children: [
//                         Icon(Icons.wifi_off, size: 16, color: Colors.orange),
//                         SizedBox(width: 8),
//                         Text('Showing offline data',
//                             style: TextStyle(color: Colors.orange)),
//                       ],
//                     ),
//                   ),
//                 Expanded(
//                   child: ListView.builder(
//                     padding: const EdgeInsets.all(12),
//                     itemCount: state.leads.length,
//                     itemBuilder: (context, index) =>
//                         _LeadCard(lead: state.leads[index], index: index),
//                   ),
//                 ),
//               ],
//             );
//           } else if (state is LeadError) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(Icons.error_outline,
//                       size: 48, color: Colors.red),
//                   const SizedBox(height: 12),
//                   Text(state.message, textAlign: TextAlign.center),
//                   const SizedBox(height: 16),
//                   ElevatedButton(
//                     onPressed: () => context
//                         .read<LeadBloc>()
//                         .add(FetchLeads(widget.token)),
//                     child: const Text('Retry'),
//                   ),
//                 ],
//               ),
//             );
//           }
//           return const SizedBox();
//         },
//       ),
//     );
//   }
// }

// class _LeadCard extends StatelessWidget {
//   final LeadModel lead;
//   final int index;
//   const _LeadCard({required this.lead, required this.index});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 10),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//       elevation: 1,
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Row(
//           children: [
//             Container(
//               width: 32,
//               height: 32,
//               decoration: BoxDecoration(
//                 color: Colors.indigo.shade50,
//                 shape: BoxShape.circle,
//               ),
//               child: Center(
//                 child: Text(
//                   '${index + 1}'.padLeft(2, '0'),
//                   style: const TextStyle(
//                       fontSize: 12,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.indigo),
//                 ),
//               ),
//             ),
//             const SizedBox(width: 10),
//             CircleAvatar(
//               radius: 20,
//               backgroundColor: Colors.indigo.shade100,
//               child: Text(
//                 lead.name.isNotEmpty ? lead.name[0].toUpperCase() : '?',
//                 style: const TextStyle(
//                     color: Colors.indigo, fontWeight: FontWeight.bold),
//               ),
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(lead.name,
//                       style:
//                           const TextStyle(fontWeight: FontWeight.bold)),
//                   Text(lead.email,
//                       style: TextStyle(
//                           color: Colors.grey[600], fontSize: 12)),
//                   Text('Created: ${lead.createdAt}',
//                       style: TextStyle(
//                           color: Colors.grey[500], fontSize: 11)),
//                   Text('Mob: ${lead.mobile}',
//                       style: TextStyle(
//                           color: Colors.grey[500], fontSize: 11)),
//                 ],
//               ),
//             ),
//             Column(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 8, vertical: 3),
//                   decoration: BoxDecoration(
//                     color: Colors.indigo.shade50,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Row(
//                     children: [
//                       Icon(Icons.location_on,
//                           size: 10, color: Colors.indigo.shade400),
//                       const SizedBox(width: 2),
//                       Text(
//                         lead.status.isEmpty ? 'Callout' : lead.status,
//                         style: TextStyle(
//                             fontSize: 10,
//                             color: Colors.indigo.shade600),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 GestureDetector(
//                   onTap: () async {
//                     final uri = Uri.parse('tel:${lead.mobile}');
//                     if (await canLaunchUrl(uri)) launchUrl(uri);
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: Colors.indigo.shade100,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Icon(Icons.call,
//                         size: 18, color: Colors.indigo.shade700),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:crm_leads/bloc/lead/bloc/lead_event.dart';
import 'package:crm_leads/bloc/lead/bloc/lead_state.dart' show LeadLoading, LeadState, LeadLoaded, LeadError;
import 'package:crm_leads/model/lead_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

// import 'package:crm_leads/bloc/lead/lead_event.dart';

import '../bloc/lead/bloc/lead_bloc.dart';

class LeadListScreen extends StatefulWidget {
  final String token;
  const LeadListScreen({super.key, required this.token});

  @override
  State<LeadListScreen> createState() => _LeadListScreenState();
}

class _LeadListScreenState extends State<LeadListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<LeadBloc>().add(FetchLeads(widget.token));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.menu, size: 20),
            SizedBox(width: 8),
            Text('Lead List',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () {})
        ],
      ),
      body: BlocBuilder<LeadBloc, LeadState>(
        builder: (context, state) {
          if (state is LeadLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is LeadLoaded) {
            return Column(
              children: [
                if (state.isOffline)
                  Container(
                    color: Colors.orange.shade100,
                    padding: const EdgeInsets.all(8),
                    child: const Row(
                      children: [
                        Icon(Icons.wifi_off, size: 16, color: Colors.orange),
                        SizedBox(width: 8),
                        Text('Showing offline data',
                            style: TextStyle(color: Colors.orange)),
                      ],
                    ),
                  ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: state.leads.length,
                    itemBuilder: (context, index) =>
                        _LeadCard(lead: state.leads[index], index: index),
                  ),
                ),
              ],
            );
          } else if (state is LeadError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline,
                      size: 48, color: Colors.red),
                  const SizedBox(height: 12),
                  Text(state.message, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context
                        .read<LeadBloc>()
                        .add(FetchLeads(widget.token)),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}

class _LeadCard extends StatelessWidget {
  final LeadModel lead;
  final int index;
  const _LeadCard({required this.lead, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${index + 1}'.padLeft(2, '0'),
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo),
                ),
              ),
            ),
            const SizedBox(width: 10),
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.indigo.shade100,
              child: Text(
                lead.name.isNotEmpty ? lead.name[0].toUpperCase() : '?',
                style: const TextStyle(
                    color: Colors.indigo, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(lead.name,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(lead.email,
                      style: TextStyle(
                          color: Colors.grey[600], fontSize: 12)),
                  Text('Created: ${lead.createdAt}',
                      style: TextStyle(
                          color: Colors.grey[500], fontSize: 11)),
                  Text('Mob: ${lead.mobile}',
                      style: TextStyle(
                          color: Colors.grey[500], fontSize: 11)),
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.indigo.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.location_on,
                          size: 10, color: Colors.indigo.shade400),
                      const SizedBox(width: 2),
                      Text(
                        lead.status.isEmpty ? 'Callout' : lead.status,
                        style: TextStyle(
                            fontSize: 10,
                            color: Colors.indigo.shade600),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: () async {
                    final uri = Uri.parse('tel:${lead.mobile}');
                    if (await canLaunchUrl(uri)) launchUrl(uri);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.indigo.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.call,
                        size: 18, color: Colors.indigo.shade700),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}