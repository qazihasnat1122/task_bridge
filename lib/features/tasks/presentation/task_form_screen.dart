import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../auth/domain/auth_provider.dart';
import '../../workspace/domain/workspace_provider.dart';
import '../../projects/domain/project_provider.dart';
import '../domain/task_model.dart';
import '../domain/task_provider.dart';
import '../domain/recurrence_rule.dart';

class TaskFormScreen extends ConsumerStatefulWidget {
  final String? projectId;
  final TaskModel? existingTask;

  const TaskFormScreen({super.key, this.projectId, this.existingTask});

  @override
  ConsumerState<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends ConsumerState<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _titleController;
  late TextEditingController _descController;
  
  TaskStatus _status = TaskStatus.todo;
  TaskPriority _priority = TaskPriority.medium;
  DateTime? _dueDate;
  String? _selectedProjectId;
  String? _selectedAssigneeId;
  RecurrenceRule? _recurrence;
  bool _isRecurrent = false;
  bool _isLoading = false;
  
  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.existingTask?.title ?? '');
    _descController = TextEditingController(text: widget.existingTask?.description ?? '');
    _status = widget.existingTask?.status ?? TaskStatus.todo;
    _priority = widget.existingTask?.priority ?? TaskPriority.medium;
    _dueDate = widget.existingTask?.dueDate;
    _selectedProjectId = widget.existingTask?.projectId ?? widget.projectId;
    _selectedAssigneeId = widget.existingTask?.assigneeId;
    _recurrence = widget.existingTask?.recurrence;
    _isRecurrent = _recurrence != null;
  }
  
  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }
  
  Future<void> _selectDueDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (date != null) {
      setState(() => _dueDate = date);
    }
  }

  void _showRecurrenceSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Select Recurrence', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              ...RecurrenceFrequency.values.map((freq) {
                return ListTile(
                  leading: const Icon(Icons.repeat, color: AppColors.primary),
                  title: Text(freq.name[0].toUpperCase() + freq.name.substring(1)),
                  onTap: () {
                    setState(() {
                      _recurrence = RecurrenceRule(frequency: freq, interval: 1);
                      _isRecurrent = true;
                    });
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            ],
          ),
        );
      }
    ).whenComplete(() {
      if (_recurrence == null && _isRecurrent) {
        setState(() {
          _isRecurrent = false;
        });
      }
    });
  }

  Future<void> _saveTask() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() {
      _isLoading = true;
    });

    try {
      final user = await ref.read(currentUserProvider.future);
      final wsId = ref.read(currentWorkspaceIdProvider);
      final repo = ref.read(taskRepositoryProvider);
      
      final isNew = widget.existingTask == null;
      final task = TaskModel(
        id: isNew ? const Uuid().v4() : widget.existingTask!.id,
        title: _titleController.text.trim(),
        description: _descController.text.trim().isEmpty ? null : _descController.text.trim(),
        workspaceId: wsId,
        projectId: _selectedProjectId,
        creatorId: isNew ? user.uid : widget.existingTask!.creatorId,
        assigneeId: _selectedAssigneeId,
        status: _status,
        priority: _priority,
        dueDate: _dueDate,
        createdAt: isNew ? DateTime.now() : widget.existingTask!.createdAt,
        recurrence: _isRecurrent ? _recurrence : null,
      );
      
      if (isNew) {
        await repo.createTask(task);
      } else {
        await repo.updateTask(task);
      }
      if (mounted) {
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final projectsAsync = ref.watch(projectsProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingTask == null ? 'New Task' : 'Edit Task'),
        actions: [
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Center(child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))),
            )
          else
            IconButton(
              icon: const Icon(Icons.check),
              onPressed: _saveTask,
            )
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Task Title',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.title),
              ),
              validator: (v) => v == null || v.trim().isEmpty ? 'Title is required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<TaskStatus>(
                    value: _status,
                    decoration: const InputDecoration(
                      labelText: 'Status', 
                      border: OutlineInputBorder(),
                    ),
                    items: TaskStatus.values.map((s) => DropdownMenuItem(value: s, child: Text(s.name))).toList(),
                    onChanged: (v) => setState(() => _status = v!),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<TaskPriority>(
                    value: _priority,
                    decoration: const InputDecoration(
                      labelText: 'Priority', 
                      border: OutlineInputBorder(),
                    ),
                    items: TaskPriority.values.map((p) => DropdownMenuItem(value: p, child: Text(p.name))).toList(),
                    onChanged: (v) => setState(() => _priority = v!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            projectsAsync.when(
              data: (projects) => DropdownButtonFormField<String>(
                value: _selectedProjectId,
                decoration: const InputDecoration(
                  labelText: 'Project', 
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.folder_outlined),
                ),
                items: [
                  const DropdownMenuItem(value: null, child: Text('No Project')),
                  ...projects.map((p) => DropdownMenuItem(value: p.id, child: Text(p.name)))
                ],
                onChanged: (v) => setState(() => _selectedProjectId = v),
              ),
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => const Text('Error loading projects'),
            ),
            const SizedBox(height: 16),
            // Mock Assignee Picker
            DropdownButtonFormField<String>(
              value: _selectedAssigneeId,
              decoration: const InputDecoration(
                labelText: 'Assignee', 
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              items: const [
                DropdownMenuItem(value: null, child: Text('Unassigned')),
                DropdownMenuItem(value: 'user_1', child: Text('Alice')),
                DropdownMenuItem(value: 'user_2', child: Text('Bob')),
              ],
              onChanged: (v) => setState(() => _selectedAssigneeId = v),
            ),
            const SizedBox(height: 16),
            ListTile(
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Colors.grey.shade400), 
                borderRadius: BorderRadius.circular(4)
              ),
              title: Text(_dueDate == null ? 'Set Due Date' : 'Due: ${_dueDate!.toLocal().toString().split(' ')[0]}'),
              trailing: const Icon(Icons.calendar_today),
              onTap: _selectDueDate,
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(4)
              ),
              child: SwitchListTile(
                title: const Text('Recurrent Task'),
                subtitle: _isRecurrent && _recurrence != null ? Text('Every ${_recurrence!.interval} ${_recurrence!.frequency.name}') : null,
                value: _isRecurrent,
                activeColor: AppColors.primary,
                onChanged: (v) {
                  if (v) {
                    _showRecurrenceSheet();
                  } else {
                    setState(() {
                      _isRecurrent = false;
                      _recurrence = null;
                    });
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
