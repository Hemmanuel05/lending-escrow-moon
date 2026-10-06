from web3 import Web3

# Existing escrow contract code

class Escrow:
    def __init__(self, w3, contract_address):
        self.w3 = w3
        self.contract = self.w3.eth.contract(address=contract_address, abi=[
            ...  # Existing ABI
        ])

    def deposit(self, amount):
        # Refactored to use transfer from instead of transferFrom
        tx = self.contract.functions.deposit(amount).buildTransaction(
            {'from': self.w3.eth.defaultAccount}
        )
        signed_tx = self.w3.eth.account.signTransaction(tx)
        tx_hash = self.w3.eth.sendRawTransaction(signed_tx.rawTransaction)
        receipt = self.w3.eth.wait_for_transaction_receipt(tx_hash)
        return receipt.status

    def withdraw(self, amount):
        tx = self.contract.functions.withdraw(amount).buildTransaction(
            {'from': self.w3.eth.defaultAccount}
        )
        signed_tx = self.w3.eth.account.signTransaction(tx)
        tx_hash = self.w3.eth.sendRawTransaction(signed_tx.rawTransaction)
        receipt = self.w3.eth.wait_for_transaction_receipt(tx_hash)
        return receipt.status
