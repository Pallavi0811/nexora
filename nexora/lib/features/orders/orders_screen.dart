import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/order_model.dart';
import '../../core/utils/formatters.dart';
import '../../shared/app_state.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  OrderStatus? _filterStatus;

  @override
  Widget build(BuildContext context) {
    final appState = AppState();
    final allOrders = appState.orders;

    final filtered = _filterStatus == null
        ? allOrders
        : allOrders.where((o) => o.status == _filterStatus).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer & B2B Orders'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Status Filters
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildFilterChip('All Orders', null),
                  _buildFilterChip('New (नवीन)', OrderStatus.newOrder),
                  _buildFilterChip('Processing', OrderStatus.processing),
                  _buildFilterChip('Shipped (पाठवले)', OrderStatus.shipped),
                  _buildFilterChip('Delivered (पोहोचले)', OrderStatus.delivered),
                ],
              ),
            ),
            const Divider(height: 1),

            Expanded(
              child: filtered.isEmpty
                  ? const Center(child: Text('No orders matching status'))
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 14),
                      itemBuilder: (context, index) {
                        final order = filtered[index];
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppColors.cardBorder),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(order.id, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                                  _buildStatusBadge(order.status),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text('Customer: ' + order.customerName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                              Text('Address: ' + order.deliveryAddress, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                              const Divider(height: 18),
                              ...order.items.map((it) => Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('x ', style: const TextStyle(fontSize: 12)),
                                      Text(Formatters.formatCurrency(it.total), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                                    ],
                                  )),
                              const Divider(height: 18),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Total: ' + Formatters.formatCurrency(order.totalAmount), style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: AppColors.primary)),
                                      Text('Profit: +' + Formatters.formatCurrency(order.totalProfit), style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w700, fontSize: 12)),
                                    ],
                                  ),
                                  DropdownButton<OrderStatus>(
                                    value: order.status,
                                    underline: const SizedBox(),
                                    items: OrderStatus.values.map((s) {
                                      return DropdownMenuItem(value: s, child: Text(s.name.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)));
                                    }).toList(),
                                    onChanged: (newSt) {
                                      if (newSt != null) {
                                        appState.updateOrderStatus(order.id, newSt);
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, OrderStatus? status) {
    final isSelected = _filterStatus == status;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => setState(() => _filterStatus = status),
        selectedColor: AppColors.primary,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : AppColors.textPrimary,
          fontWeight: FontWeight.w700,
          fontSize: 11,
        ),
      ),
    );
  }

  Widget _buildStatusBadge(OrderStatus status) {
    Color bg = AppColors.primaryLight;
    Color fg = AppColors.primary;
    if (status == OrderStatus.delivered) {
      bg = AppColors.successLight;
      fg = AppColors.success;
    } else if (status == OrderStatus.processing) {
      bg = AppColors.accentLight;
      fg = AppColors.warning;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Text(status.name.toUpperCase(), style: TextStyle(color: fg, fontSize: 10, fontWeight: FontWeight.w800)),
    );
  }
}
