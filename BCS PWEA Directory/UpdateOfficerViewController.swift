import UIKit

class UpdateOfficerViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate {

    var alert: UIAlertController!
    var loading: UIAlertController!
    var rnd: Int!

    @IBOutlet weak var nameTF: UITextField!
    @IBOutlet weak var offiEmailTF: UITextField!
    @IBOutlet weak var offiNoTF: UITextField!
    @IBOutlet weak var offiMobileTF: UITextField!
    @IBOutlet weak var pNoTF: UITextField!
    @IBOutlet weak var desigTF: UITextField!
    @IBOutlet weak var subDivTF: UITextField!

    @IBOutlet weak var zoneName: UIButton!
    @IBOutlet weak var circleName: UIButton!
    @IBOutlet weak var divisionName: UIButton!
    @IBOutlet weak var bgBtn: UIButton!
    @IBOutlet weak var batchBtn: UIButton!

    @IBOutlet weak var img: UIImageView!

    var zones = [String]()
    var circles = [String]()
    var divisions = [String]()

    var bgs = ["A+", "A-", "AB+", "AB-", "B+", "B-", "O+", "O-"]
    var batches = ["Select Batch","Ex-Cadre","Dir-Rec","15","16","17"]

    var ID: String!
    var officer: Officer!

    var zone: String = ""
    var circle: String = ""
    var division: String = ""
    var bg: String = ""
    var batch: String = ""

    // MARK: - LIFE CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        getZone()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        mobileNumberAlert(msg: "Enter your desired number.")
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        if let id = UserDefaults.standard.string(forKey: "userId") {
            self.ID = id
            let officer = getOfficerByNumber(number: id)
            setValueToLbl(officer: officer)
        }
    }

    // MARK: - ALERT: MOBILE NUMBER
    func mobileNumberAlert(msg: String) {

        let alert = UIAlertController(title: "Mobile Number",
                                      message: msg,
                                      preferredStyle: .alert)

        alert.addTextField { $0.placeholder = "01*********" }

        let ok = UIAlertAction(title: "OK", style: .default) { _ in
            let text = alert.textFields?.first?.text ?? ""

            if self.isValid(number: text) {
                self.sendSMS(number: text)
            } else {
                self.mobileNumberAlert(msg: "Invalid Number!!")
            }
        }

        alert.addAction(ok)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        present(alert, animated: true)
    }

    // MARK: - SET UI DATA
    func setValueToLbl(officer: Officer) {

        self.officer = officer

        nameTF.text = officer.Name
        offiEmailTF.text = officer.PersonalEmail
        offiNoTF.text = officer.OffcialNumber
        offiMobileTF.text = officer.OfficialMobileNumber
        pNoTF.text = officer.PersonalMobile
        desigTF.text = officer.Designation
        subDivTF.text = officer.Sub_division

        zoneName.setTitle(officer.Zone, for: .normal)
        circleName.setTitle(officer.Circle, for: .normal)
        divisionName.setTitle(officer.Division, for: .normal)

        if let url = URL(string: officer.ImageUrl), !officer.ImageUrl.isEmpty {
            img.downloadImageFrom(link: officer.ImageUrl, contentMode: .scaleAspectFit)
        } else {
            img.image = UIImage(named: "man")
        }
    }

    // MARK: - FIND OFFICER
    func getOfficerByNumber(number: String) -> Officer {

        var found: Officer!

        if let data = UserDefaults.standard.data(forKey: "Officer"),
           let list = NSKeyedUnarchiver.unarchiveObject(with: data) as? [Officer] {

            for o in list {
                if number == o.OfficialMobileNumber ||
                   number == o.PersonalMobile ||
                   number == o.OffcialNumber ||
                   number == o.PersonalNumberOfficel {
                    found = o
                    break
                }
            }
        }

        return found
    }

    // MARK: - ZONES
    func getZone() {

        zones.removeAll()

        if let data = UserDefaults.standard.data(forKey: "Zone"),
           let list = NSKeyedUnarchiver.unarchiveObject(with: data) as? [Zone] {

            for z in list {
                zones.append(z.Zone_Name)
            }
        }
    }

    // MARK: - VALID NUMBER CHECK
    func isValid(number: String) -> Bool {

        if let data = UserDefaults.standard.data(forKey: "Officer"),
           let list = NSKeyedUnarchiver.unarchiveObject(with: data) as? [Officer] {

            for o in list {
                if number == o.PersonalMobile ||
                   number == o.OfficialMobileNumber ||
                   number == o.OffcialNumber ||
                   number == o.PersonalNumberOfficel {
                    return true
                }
            }
        }
        return false
    }

    // MARK: - SMS (SAFE)
    func sendSMS(number: String) {

        let code = Int.random(in: 10000...99999)
        self.rnd = code

        let url = URL(string: "http://www.bcspwea.com.bd/pwd/sms.php?code=\(code)&number=\(number)")!

        URLSession.shared.dataTask(with: url).resume()

        DispatchQueue.main.async {
            self.mobileNumberAlert(msg: "Put the PIN sent to your number")
        }
    }

    // MARK: - PICKER (MINIMAL SAFE)
    func numberOfComponents(in pickerView: UIPickerView) -> Int { 1 }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return zones.count
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return zones[row]
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        zone = zones[row]
        zoneName.setTitle(zone, for: .normal)
        alert.dismiss(animated: true)
    }
}
