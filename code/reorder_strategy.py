"""Strategy pattern for supplier reorder delivery channels.

This is a small educational example. It does not send real email or API requests.
"""
from abc import ABC, abstractmethod
from dataclasses import dataclass


@dataclass(frozen=True)
class ReorderDraft:
    supplier_email: str
    order_number: str
    item_count: int


class ReorderStrategy(ABC):
    @abstractmethod
    def send(self, draft: ReorderDraft) -> str:
        """Return a delivery status for the selected channel."""
        raise NotImplementedError


class ManualApprovalStrategy(ReorderStrategy):
    def send(self, draft: ReorderDraft) -> str:
        return f"Order {draft.order_number} is waiting for owner approval."


class EmailDraftStrategy(ReorderStrategy):
    def send(self, draft: ReorderDraft) -> str:
        # Replace this placeholder with a configured email provider.
        return f"Email draft prepared for {draft.supplier_email}: {draft.order_number}"


class ReorderService:
    def __init__(self, strategy: ReorderStrategy) -> None:
        self._strategy = strategy

    def change_strategy(self, strategy: ReorderStrategy) -> None:
        self._strategy = strategy

    def create_supplier_order(self, draft: ReorderDraft) -> str:
        if draft.item_count <= 0:
            raise ValueError("Order must contain at least one item.")
        return self._strategy.send(draft)


if __name__ == "__main__":
    draft = ReorderDraft("supplier@example.com", "PO-2026-001", 3)
    service = ReorderService(ManualApprovalStrategy())
    print(service.create_supplier_order(draft))
    service.change_strategy(EmailDraftStrategy())
    print(service.create_supplier_order(draft))
