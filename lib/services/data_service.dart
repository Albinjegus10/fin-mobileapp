import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction.dart';
import '../models/account.dart';

class DataService {
  static const String _transactionsKey = 'transactions';
  static const String _accountsKey = 'accounts';

  static Future<List<Transaction>> getTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final String? transactionsJson = prefs.getString(_transactionsKey);
    
    if (transactionsJson == null) return [];
    
    final List<dynamic> transactionsList = json.decode(transactionsJson);
    return transactionsList.map((json) => Transaction.fromMap(json)).toList();
  }

  static Future<void> saveTransaction(Transaction transaction) async {
    final transactions = await getTransactions();
    final newId = transactions.isEmpty ? 1 : transactions.map((t) => t.id ?? 0).reduce((a, b) => a > b ? a : b) + 1;
    final newTransaction = transaction.copyWith(id: newId);
    transactions.insert(0, newTransaction);
    await _saveTransactions(transactions);
  }

  static Future<void> updateTransaction(int index, Transaction transaction) async {
    final transactions = await getTransactions();
    if (index < transactions.length) {
      transactions[index] = transaction;
      await _saveTransactions(transactions);
    }
  }

  static Future<void> deleteTransaction(int index) async {
    final transactions = await getTransactions();
    if (index < transactions.length) {
      transactions.removeAt(index);
      await _saveTransactions(transactions);
    }
  }

  static Future<void> _saveTransactions(List<Transaction> transactions) async {
    final prefs = await SharedPreferences.getInstance();
    final String transactionsJson = json.encode(
      transactions.map((t) => t.toMap()).toList(),
    );
    await prefs.setString(_transactionsKey, transactionsJson);
  }

  static Future<List<Account>> getAccounts() async {
    final prefs = await SharedPreferences.getInstance();
    final String? accountsJson = prefs.getString(_accountsKey);
    
    if (accountsJson == null) return [];
    
    final List<dynamic> accountsList = json.decode(accountsJson);
    return accountsList.map((json) => Account.fromMap(json)).toList();
  }

  static Future<void> saveAccount(Account account) async {
    final accounts = await getAccounts();
    final newId = accounts.isEmpty ? 1 : accounts.map((a) => a.id ?? 0).reduce((a, b) => a > b ? a : b) + 1;
    final newAccount = account.copyWith(id: newId);
    accounts.add(newAccount);
    await _saveAccounts(accounts);
  }

  static Future<void> updateAccount(int index, Account account) async {
    final accounts = await getAccounts();
    if (index < accounts.length) {
      accounts[index] = account;
      await _saveAccounts(accounts);
    }
  }

  static Future<void> deleteAccount(int index) async {
    final accounts = await getAccounts();
    if (index < accounts.length) {
      accounts.removeAt(index);
      await _saveAccounts(accounts);
    }
  }

  static Future<void> _saveAccounts(List<Account> accounts) async {
    final prefs = await SharedPreferences.getInstance();
    final String accountsJson = json.encode(
      accounts.map((a) => a.toMap()).toList(),
    );
    await prefs.setString(_accountsKey, accountsJson);
  }
}