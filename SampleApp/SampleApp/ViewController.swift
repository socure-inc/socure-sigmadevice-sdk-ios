//
//  ViewController.swift
//  SampleApp
//
//  Copyright © 2025 Socure. All rights reserved.
//

import UIKit
import DeviceRisk

class ViewController: UIViewController {

    @IBOutlet weak var titleLabel:UILabel?
    @IBOutlet weak var uploadButton:UIButton?
    @IBOutlet weak var resultsTextView:UITextView?
    var sessionToken: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        resultsTextView?.text = "Results will be shown here."
    }

    @IBAction func uploadData(sender:UIButton) {
        SigmaDevice.processDevice() { result, error in
            guard let error = error else {
                self.resultsTextView?.text = "sessionToken is \(result ?? "not generated")"
                self.sessionToken = result
                return
            }

            switch error {
            case .unknownError, .dataFetchError:
                self.resultsTextView?.text = "unknown error"
            case .dataUploadError(let code, let message):
                self.resultsTextView?.text = "\(code ?? ""): \(message ?? "")"
            case .networkConnectionError(let nsUrlError):
                self.resultsTextView?.text = "\(nsUrlError)"
            default:
                self.resultsTextView?.text = "unknown error"
            }
        }
    }
    
}
