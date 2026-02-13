//
//  Utils.swift
//  MVVMSample
//

import Foundation

/// Returns the two largest numbers in an array
/// - Parameter array: An array of integers
/// - Returns: A tuple containing the two largest numbers (largest, secondLargest), or nil if array has fewer than 2 elements
func twoLargestNumbers(in array: [Int]) -> (largest: Int, secondLargest: Int)? {
    guard array.count >= 2 else { return nil }
    
    var largest = Int.min
    var secondLargest = Int.min
    
    for number in array {
        if number > largest {
            secondLargest = largest
            largest = number
        } else if number > secondLargest {
            secondLargest = number
        }
    }
    
    return (largest, secondLargest)
}
