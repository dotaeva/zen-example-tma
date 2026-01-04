//
//  TransactionState.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

public enum TransactionState<T, E> {
    case none
    case loading
    case success(T)
    case failure(E)
}

extension TransactionState {
    public var isNone: Bool {
        if case .none = self {
            return true
        }
        return false
    }

    public var isLoading: Bool {
        if case .loading = self {
            return true
        }
        return false
    }
    
    public var isSuccess: Bool {
        if case .success = self {
            return true
        }
        return false
    }
    
    public var successValue: T? {
        if case .success(let result) = self {
            return result
        }
        return nil
    }
    
    public var isFailure: Bool {
        if case .failure = self {
            return true
        }
        return false
    }
    
    public var failureValue: E? {
        if case .failure(let error) = self {
            return error
        }
        return nil
    }
}
