import 'package:flutter/material.dart';
import '../controllers/activity_controller.dart';
import '../models/activity.dart';

class ActivityFormView extends StatefulWidget {
  final Activity? activity;
  const ActivityFormView({super.key, this.activity});

  @override
  State<ActivityFormView> createState() => _ActivityFormViewState();
}

class _ActivityFormViewState extends State<ActivityFormView> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _controller = ActivityController();

  @override
  void initState() {
    super.initState();
    if (widget.activity != null) {
      _titleCtrl.text = widget.activity!.title;
      _descCtrl.text = widget.activity!.description;
    }
  }

  Future<void> _save() async {
    final title = _titleCtrl.text.trim();
    final desc = _descCtrl.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập tiêu đề')));
      return;
    }
    if (widget.activity == null) {
      await _controller.addActivity(title, desc);
    } else {
      await _controller.updateActivity(
          widget.activity!.copyWith(title: title, description: desc));
    }
    if (mounted) Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.activity != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Chỉnh sửa hoạt động' : 'Thêm hoạt động'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(
                labelText: 'Tiêu đề', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: TextField(
              controller: _descCtrl,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: const InputDecoration(
                  labelText: 'Mô tả',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save),
              label: const Text('Lưu'),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14)),
            ),
          ),
        ]),
      ),
    );
  }
}
