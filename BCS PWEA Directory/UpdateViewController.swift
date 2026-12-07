import UIKit

class UpdateViewController: UIViewController {

    @IBOutlet weak var sponsor: UIImageView!
    @IBOutlet weak var sponsor1: UIImageView!
    @IBOutlet weak var updateBtn: UIButton!
    @IBOutlet weak var loading: UIActivityIndicatorView!

    var loadingalert : UIAlertController!
    var officers = [Officer]()
    var zones = [Zone]()
    var circles = [Circle]()
    var divisions = [Division]()

    let zoneData = "http://bcspwea.com.bd/pwd/zonedataretrive.php"
    let circleUrl = "http://bcspwea.com.bd/pwd/circledataretrieve.php"
    let divisionUrl = "http://bcspwea.com.bd/pwd/divisiondataretrieve.php"

    // MARK: - UPDATE CLICK
    @IBAction func onUpdateClick(_ sender: Any) {

        let check = NetworkCheck()

        officers.removeAll()
        zones.removeAll()
        circles.removeAll()
        divisions.removeAll()

        if check.isInternetAvailable() {

            DispatchQueue.main.async {
                self.hide(view: self.updateBtn)
                self.show(view: self.loading)
            }

            getOfficersData()
        } else {
            DispatchQueue.main.async {
                self.showAlertButtonTapped()
            }
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        hide(view: loading)

        showSponsor(url: "http://bcspwea.com.bd/pwd/img/fresh.png", img: sponsor)
        showSponsor(url: "http://bcspwea.com.bd/pwd/img/fresh1.png", img: sponsor1)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)

        let check = NetworkCheck()
        let isNew = UserDefaults.standard.integer(forKey: "update")

        if check.isInternetAvailable() && isNew == 1 {

            DispatchQueue.main.async {
                self.loadingalert = self.displaySignUpPendingAlert()
                self.hide(view: self.updateBtn)
                self.show(view: self.loading)
            }

            getOfficersData()
        }
    }

    // MARK: - SAFE IMAGE LOAD
    func showSponsor(url: String, img: UIImageView) {
        guard let catPictureURL = URL(string: url) else { return }

        URLSession.shared.dataTask(with: catPictureURL) { data, response, error in

            if let data = data, let image = UIImage(data: data) {

                DispatchQueue.main.async {
                    img.image = image
                }
            }

        }.resume()
    }

    // MARK: - ALERT
    func displaySignUpPendingAlert() -> UIAlertController {

        let pending = UIAlertController(
            title: "",
            message: "\n Please wait \n It may take few minutes.",
            preferredStyle: .alert
        )

        let indicator = UIActivityIndicatorView(frame: pending.view.bounds)
        indicator.color = .green
        indicator.startAnimating()

        pending.view.addSubview(indicator)

        DispatchQueue.main.async {
            self.present(pending, animated: true)
        }

        return pending
    }

    func show(view: UIView) {
        DispatchQueue.main.async {
            view.isHidden = false
        }
    }

    func hide(view: UIView) {
        DispatchQueue.main.async {
            view.isHidden = true
        }
    }

    func showAlertButtonTapped() {
        DispatchQueue.main.async {
            let alert = UIAlertController(
                title: "No Internet Connection",
                message: "Make sure your device is connected to the internet",
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alert, animated: true)
        }
    }

    // MARK: - OFFICERS (FIXED)
    func getOfficersData() {

        let url = URL(string: "http://bcspwea.com.bd/pwd/officer_data_retrive.php")!

        URLSession.shared.dataTask(with: url) { data, _, _ in

            guard let data = data else { return }

            do {
                let json = try JSONSerialization.jsonObject(with: data) as? NSDictionary

                if let res = json?["results"] as? NSArray {

                    for item in res {
                        if let dict = item as? NSDictionary {
                            self.assignOfficersValue(officer: dict)
                        }
                    }

                    let officerData = NSKeyedArchiver.archivedData(withRootObject: self.officers)
                    UserDefaults.standard.set(officerData, forKey: "Officer")

                    self.getZoneData()
                }

            } catch {
                print("Officer parse error")
            }

        }.resume()
    }

    // MARK: - ZONE (FIXED UI CHAIN)
    func getZoneData() {

        URLSession.shared.dataTask(with: URL(string: zoneData)!) { data, _, _ in

            guard let data = data else { return }

            do {
                let json = try JSONSerialization.jsonObject(with: data) as? NSDictionary

                if let res = json?["results"] as? NSArray {

                    for item in res {
                        if let dict = item as? NSDictionary {
                            self.assignZoneValue(zone: dict)
                        }
                    }

                    let zoneData = NSKeyedArchiver.archivedData(withRootObject: self.zones)
                    UserDefaults.standard.set(zoneData, forKey: "Zone")

                    self.getCircleData()
                }

            } catch {}

        }.resume()
    }

    // MARK: - CIRCLE
    func getCircleData() {

        URLSession.shared.dataTask(with: URL(string: circleUrl)!) { data, _, _ in

            guard let data = data else { return }

            do {
                let json = try JSONSerialization.jsonObject(with: data) as? NSDictionary

                if let res = json?["results"] as? NSArray {

                    for item in res {
                        if let dict = item as? NSDictionary {
                            self.assignCircleValue(circle: dict)
                        }
                    }

                    let circleData = NSKeyedArchiver.archivedData(withRootObject: self.circles)
                    UserDefaults.standard.set(circleData, forKey: "Circle")

                    self.getDivisionData()
                }

            } catch {}

        }.resume()
    }

    // MARK: - DIVISION (FINAL STEP → UI UPDATE FIXED HERE)
    func getDivisionData() {

        URLSession.shared.dataTask(with: URL(string: divisionUrl)!) { data, _, _ in

            guard let data = data else { return }

            do {
                let json = try JSONSerialization.jsonObject(with: data) as? NSDictionary

                if let res = json?["results"] as? NSArray {

                    for item in res {
                        if let dict = item as? NSDictionary {
                            self.assignDivisionValue(division: dict)
                        }
                    }

                    let divisionData = NSKeyedArchiver.archivedData(withRootObject: self.divisions)
                    UserDefaults.standard.set(divisionData, forKey: "Division")

                    UserDefaults.standard.set(0, forKey: "update")

                    // 🚨 ALL UI FIXED HERE
                    DispatchQueue.main.async {

                        self.show(view: self.updateBtn)
                        self.hide(view: self.loading)

                        if self.loadingalert != nil {
                            self.loadingalert.dismiss(animated: true)
                        }

                        self.tabBarController?.tabBar.items?[2].badgeValue = nil

                        if UserDefaults.standard.integer(forKey: "first") == 1 {
                            self.dismiss(animated: true)
                        }
                    }
                }

            } catch {}

        }.resume()
    }

    // MARK: - HELPERS
    func assignZoneValue(zone: NSDictionary) {
        zones.append(Zone(Id: zone["Id"] as! String,
                           Zone_Name: zone["Zone_Name"] as! String))
    }

    func assignCircleValue(circle: NSDictionary) {
        circles.append(Circle(Id: circle["Id"] as! String,
                              Circle_Name: circle["Circle_Name"] as! String,
                              Circle_Zone: circle["Circle_Zone"] as! String))
    }

    func assignDivisionValue(division: NSDictionary) {
        divisions.append(Division(Id: division["Id"] as! String,
                                  Division_Name: division["Division_Name"] as! String,
                                  Division_Circle: division["Division_Circle"] as! String))
    }
    func assignOfficersValue(officer: NSDictionary) {

        let url = officer.value(forKey: "Image") as? String ?? ""

        officers.append(Officer(
            userId: officer.value(forKey: "userId") as! String,
            SN: officer.value(forKey: "SN") as! String,
            Name: officer.value(forKey: "Name") as! String,
            Batch: officer.value(forKey: "Batch") as! String,
            Designation: officer.value(forKey: "Designation") as! String,
            Sub_cadre: officer.value(forKey: "Sub_cadre") as! String,
            Zone: officer.value(forKey: "Zone") as! String,
            Circle: officer.value(forKey: "Circle") as! String,
            Division: officer.value(forKey: "Division") as! String,
            Sub_division: officer.value(forKey: "Sub_division") as! String,
            DOB: officer.value(forKey: "DOB") as! String,
            HomeDistrict: officer.value(forKey: "HomeDistrict") as! String,
            Blood: officer.value(forKey: "Blood") as! String,
            OfficialEmail: officer.value(forKey: "OfficialEmail") as! String,
            PersonalEmail: officer.value(forKey: "PersonalEmail") as! String,
            OffcialNumber: officer.value(forKey: "OffcialNumber") as! String,
            Fax: officer.value(forKey: "Fax") as! String,
            OfficialMobileNumber: officer.value(forKey: "OfficialMobileNumber") as! String,
            PersonalMobile: officer.value(forKey: "PersonalMobile") as! String,
            Date: officer.value(forKey: "Date") as! String,
            Image: Data(),
            PersonalNumberOfficel: officer.value(forKey: "PersonalNumberOfficel") as! String,
            Time: officer.value(forKey: "Time") as! String,
            UpdateDate: officer.value(forKey: "UpdateDate") as! String,
            ImageUrl: url
        ))
    }
}
