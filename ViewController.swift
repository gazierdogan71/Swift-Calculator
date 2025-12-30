//
//  ViewController.swift
//  P01_Calculator
//
//  Created by Gazi Erdoğan on 29.12.2025.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var txtNum1: UITextField!
    @IBOutlet weak var txtNum2: UITextField!
    @IBOutlet weak var lblResult: UILabel!
    
    override func viewDidLoad()
    {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func btnPlus(_ sender: Any)
    {
        lblResult.text = "Result is : \(returnResult(processType: "+"))"
    }
    
    
    @IBAction func btnMinus(_ sender: Any)
    {
        lblResult.text = "Result is : \(returnResult(processType: "-"))"
    }
    
    @IBAction func btnMultply(_ sender: Any)
    {
        lblResult.text = "Result is : \(returnResult(processType: "*"))"
    }
    
    @IBAction func btnDivide(_ sender: Any)
    {
        lblResult.text = "Result is : \(returnResult(processType: "/"))"
    }
    
    func returnResult(processType: String) -> Int32
    {
        var retNum : Int32 = 0
        
        if let num1 = Int32(txtNum1.text ?? "0"), let num2 = Int32(txtNum2.text ?? "0")
        {
            if   processType == "+"
            {
                retNum = num1 + num2
            }
            else if processType == "-"
            {
                retNum =  num1 - num2
            }
            else if processType == "*"
            {
                retNum =  num1 * num2
            }
            else if processType == "/"
            {
                retNum =  num1 / num2
            }
        }
        else
        {
            retNum = 0
        }
        
        return retNum
    }
    
    
    
}

