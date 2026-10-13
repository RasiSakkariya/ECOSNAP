
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/task_provider.dart';
import '../../core/app_theme.dart';
import 'task_detail_screen.dart';

class WorkerHomeScreen extends StatefulWidget {
  const WorkerHomeScreen({super.key});

  @override
  State<WorkerHomeScreen> createState() => _WorkerHomeScreenState();
}

class _WorkerHomeScreenState extends State<WorkerHomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = Provider.of<AuthProvider>(context, listen: false).user;
      if (user != null) {
        Provider.of<TaskProvider>(context, listen: false).fetchTasks(user.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).user;
    final String userName = (user?.name != null && user!.name.isNotEmpty) ? user.name : 'Worker';

    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        // Filter tasks that are NOT completed
        final upcomingTasks = taskProvider.tasks.where((t) => t['status'] != 'completed').toList();

        return Scaffold(
          backgroundColor: AppTColors.backgroundWhite,
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('My Assignments', 
                  style: TextStyle(color: AppTColors.darkText, fontWeight: FontWeight.bold)),
                Text(
                  'Hello, $userName',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12, fontWeight: FontWeight.normal),
                ),
              ],
            ),
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: false,
            iconTheme: const IconThemeData(color: AppTColors.darkText),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  if (user != null) {
                    taskProvider.fetchTasks(user.id);
                  }
                },
              )
            ],
          ),
          body: taskProvider.isLoading
              ? const Center(child: CircularProgressIndicator(color: AppTColors.primaryGreen))
              : upcomingTasks.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.all(20),
                      itemCount: upcomingTasks.length,
                      itemBuilder: (context, index) {
                        final task = upcomingTasks[index];
                        return _buildAnimatedTaskCard(context, task, index);
                      },
                    ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.task_alt, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text('No pending tasks!', style: AppTColors.heading2.copyWith(color: Colors.grey)),
          const SizedBox(height: 8),
          const Text('You are all caught up.', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildAnimatedTaskCard(BuildContext context, dynamic task, int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 300 + (index * 100)),
      curve: Curves.easeOutQuad,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 50 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: _buildTaskCard(context, task),
    );
  }

  Widget _buildTaskCard(BuildContext context, dynamic task) {
    // 1. DETERMINE IF IT'S A REQUEST OR DONATION
    final bool isRequest = task['requestId'] != null;
    final bool isDonation = task['donationId'] != null;
    final dynamic source = isRequest ? task['requestId'] : task['donationId'];

    // 2. EXTRACT ADDRESS (Safe Navigation)
    String address = 'No Address Provided';
    try {
      if (source != null && source['userId'] != null) {
        address = source['userId']['address'] ?? 'Address not set';
      }
    } catch (e) {
      address = 'Error loading address';
    }

    // 3. EXTRACT DATE
    // For requests, date is in task['scheduledDate']. 
    // For donations, it's in source['collectionDate'].
    String date = 'Pending';
    String rawDate = '';
    
    if (task['scheduledDate'] != null) {
      rawDate = task['scheduledDate'].toString();
    } else if (isDonation && source['collectionDate'] != null) {
      rawDate = source['collectionDate'].toString();
    }

    if (rawDate.isNotEmpty) {
      date = rawDate.split('T')[0]; // Gets YYYY-MM-DD
    }

    // 4. EXTRACT ID
    final String rawId = task['_id'].toString();
    final String displayId = rawId.length > 6 
        ? rawId.substring(rawId.length - 6).toUpperCase()
        : rawId.toUpperCase();

    // 5. ITEM DESCRIPTION
    String itemDescription = 'General Task';
    if (isRequest) {
      itemDescription = "${source['classification'] ?? 'Waste'} Collection";
    } else if (isDonation) {
      itemDescription = "${source['itemType'] ?? 'Item'} Donation";
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TaskDetailScreen(task: task),
              ),
            );
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isDonation ? Colors.blue.shade50 : AppTColors.lightGreen,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'TASK #$displayId',
                        style: TextStyle(
                          color: isDonation ? Colors.blue.shade700 : AppTColors.darkGreen, 
                          fontWeight: FontWeight.bold, 
                          fontSize: 11
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          date,
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 2.0),
                      child: Icon(Icons.location_on, color: AppTColors.primaryGreen, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        address,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTColors.darkText),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(height: 1, color: Color(0xFFF3F4F6)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isDonation ? Icons.volunteer_activism_outlined : Icons.inventory_2_outlined, 
                          size: 18, 
                          color: Colors.grey.shade600
                        ),
                        const SizedBox(width: 8),
                        Text(
                          itemDescription.toUpperCase(), 
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontWeight: FontWeight.w600)
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppTColors.backgroundWhite,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: AppTColors.primaryGreen),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}