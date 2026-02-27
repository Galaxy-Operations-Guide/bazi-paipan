import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../result/result_page.dart';

class FormPage extends ConsumerStatefulWidget {
  const FormPage({super.key});

  @override
  ConsumerState<FormPage> createState() => _FormPageState();
}

class _FormPageState extends ConsumerState<FormPage> {
  final _nameController = TextEditingController();
  DateTime _birthDate = DateTime(1998, 8, 9);
  TimeOfDay _birthTime = const TimeOfDay(hour: 4, minute: 30);
  String _gender = '男';
  bool _isSolarTerm = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('排盘'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 姓名
            _buildLabel('姓名（选填）'),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                hintText: '请输入姓名',
              ),
            ),
            const SizedBox(height: 24),
            
            // 出生日期
            _buildLabel('出生日期', required: true),
            _buildDatePicker(),
            const SizedBox(height: 24),
            
            // 出生时间
            _buildLabel('出生时间', required: true),
            _buildTimePicker(),
            const SizedBox(height: 24),
            
            // 性别
            _buildLabel('性别', required: true),
            _buildGenderSelector(),
            const SizedBox(height: 24),
            
            // 真太阳时
            SwitchListTile(
              title: const Text('使用真太阳时'),
              subtitle: const Text('更精确的八字计算'),
              value: _isSolarTerm,
              onChanged: (value) => setState(() => _isSolarTerm = value),
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 32),
            
            // 提交按钮
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _onSubmit,
                child: const Text('开始排盘'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text, {bool required = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(
            text,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          if (required)
            const Text(' *', style: TextStyle(color: Colors.red)),
        ],
      ),
    );
  }

  Widget _buildDatePicker() {
    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: _birthDate,
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
        );
        if (date != null) {
          setState(() => _birthDate = date);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Text(
              DateFormat('yyyy年  MM月  dd日').format(_birthDate),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            const Icon(Icons.calendar_today),
          ],
        ),
      ),
    );
  }

  Widget _buildTimePicker() {
    return InkWell(
      onTap: () async {
        final time = await showTimePicker(
          context: context,
          initialTime: _birthTime,
        );
        if (time != null) {
          setState(() => _birthTime = time);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Text(
              '${_birthTime.hour.toString().padLeft(2, '0')}:${_birthTime.minute.toString().padLeft(2, '0')}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            const Icon(Icons.access_time),
          ],
        ),
      ),
    );
  }

  Widget _buildGenderSelector() {
    return Row(
      children: [
        Expanded(
          child: RadioListTile<String>(
            title: const Text('男'),
            value: '男',
            groupValue: _gender,
            onChanged: (value) => setState(() => _gender = value!),
            contentPadding: EdgeInsets.zero,
          ),
        ),
        Expanded(
          child: RadioListTile<String>(
            title: const Text('女'),
            value: '女',
            groupValue: _gender,
            onChanged: (value) => setState(() => _gender = value!),
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }

  void _onSubmit() {
    // 跳转到结果页
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ResultPage(
          name: _nameController.text.isEmpty ? null : _nameController.text,
          birthDate: _birthDate,
          birthTime: _birthTime,
          gender: _gender,
          isSolarTerm: _isSolarTerm,
        ),
      ),
    );
  }
}
