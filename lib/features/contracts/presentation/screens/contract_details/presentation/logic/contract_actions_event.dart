import 'package:equatable/equatable.dart';

/// أكشنز العقد اللي محتاجة `Clients.FullAccess`.
enum ContractAction { cancel, delete }

sealed class ContractActionsEvent extends Equatable {
  final int id;

  /// العميل صاحب العقد — عشان شاشة العميل تتحدّث.
  final int? clientId;

  const ContractActionsEvent(this.id, {this.clientId});

  ContractAction get action;

  @override
  List<Object?> get props => [id, clientId];
}

/// إلغاء: البضاعة بترجع للمخزن والمقدم بيترد من الخزنة.
class CancelContractEvent extends ContractActionsEvent {
  const CancelContractEvent(super.id, {super.clientId});

  @override
  ContractAction get action => ContractAction.cancel;
}

/// حذف نهائي — للعقد الملغي بس.
class DeleteContractEvent extends ContractActionsEvent {
  const DeleteContractEvent(super.id, {super.clientId});

  @override
  ContractAction get action => ContractAction.delete;
}
