//
//  ViewController.swift
//  HaritalarUygulamasi
//
//  Created by Hatice Kar on 25.08.2024.
//

import UIKit
import MapKit
import CoreLocation
import CoreData

class MapsViewController: UIViewController, MKMapViewDelegate, CLLocationManagerDelegate {
    
    @IBOutlet weak var mapView: MKMapView!
    @IBOutlet weak var isimTextField: UITextField!
    @IBOutlet weak var notTextField: UITextField!
    
    var locationManager = CLLocationManager() //konumla ilgili işlemleri yönetmemizi sağlar
    var secilenLatitude = Double()
    var secilenLongitude = Double()
    
    var secilenIsim = ""
    var secilenId : UUID?
    
    var annotationTitle = ""
    var annotationSubtitle = ""
    var annotationLatitude = Double()
    var annotationLongitude = Double()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        mapView.delegate = self //MKMapViewDelegate
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest // ne kadar doğru konumu almak istediğimizi soruyor
        locationManager.requestWhenInUseAuthorization() //kullanıcıdan izin almak için
        locationManager.startUpdatingLocation() // konumu güncellemek
        
        let gestureRecognizer = UILongPressGestureRecognizer(target: self, action: #selector(konumSec(gestureRecognizer: ))) //uzun basınca algılama
        gestureRecognizer.minimumPressDuration = 3 //kaç sn basılı tutunca algılasın
        mapView.addGestureRecognizer(gestureRecognizer)
        
        if secilenIsim != ""{
            //core datadan verileri çek
            if let uuidString = secilenId?.uuidString{
                //print(uuidString)
                
                let appDelegate = UIApplication.shared.delegate as! AppDelegate
                let context = appDelegate.persistentContainer.viewContext
                let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "Yer")
                fetchRequest.predicate = NSPredicate(format: "id = %@", uuidString) // filtreleme işlemi yapıyoruz
                fetchRequest.returnsObjectsAsFaults = false
                
                do{
                    let sonuclar = try context.fetch(fetchRequest)
                    if sonuclar.count > 0{
                        for sonuc in sonuclar as! [NSManagedObject]{
                            if let isim = sonuc.value(forKey: "isim") as? String{
                                annotationTitle = isim
                                if let not = sonuc.value(forKey: "not") as? String{
                                    annotationSubtitle = not
                                    if let latitude = sonuc.value(forKey: "latitude") as? Double{
                                        annotationLatitude = latitude
                                        if let longitude = sonuc.value(forKey: "longitude") as? Double{
                                            annotationLongitude = longitude
                                            
                                            let annotation = MKPointAnnotation()
                                            annotation.title = annotationTitle
                                            annotation.subtitle = annotationSubtitle
                                            
                                            let coordinate = CLLocationCoordinate2D(latitude: annotationLatitude, longitude: annotationLongitude)
                                            annotation.coordinate = coordinate
                                            
                                            mapView.addAnnotation(annotation)
                                            isimTextField.text = annotationTitle
                                            notTextField.text = annotationSubtitle
                                            
                                            // burada konum değişince yine işaretlediğimiz yeri göstermesi için yazılan kodlar var
                                            locationManager.stopUpdatingLocation()
                                            let span = MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                                            let region = MKCoordinateRegion(center: coordinate, span: span)
                                            mapView.setRegion(region, animated: true)
                                        }
                                    }
                                    
                                }
                            }
                            // her şeyi core dataya kayıt edicek boş veri bırakılmasına izin verilmez hata verecek ise iç içe if kullanılacak
                            // if let let iç içe olması olur- çünkü zaten bir anotasyon oluşturacağız bundan dolayı da bunların hepsine ihtiyacımız olacak
                        }
                    }
                }catch{
                    print("Hata")
                }
            }
            
            
        }else {
            //yeni veri ekleme geldi
        }
    }
    
    //aşağıdaki fonksiyonda amaç annotation u özelleştirmek yani bulunduğumuz yerden işaretlediğimiz yere nasıl gideriz onu için navigasyona yönlendirmesi gibi
    
    func mapView(_ mapView: MKMapView, viewFor annotation: any MKAnnotation) -> MKAnnotationView? {
        if annotation is MKUserLocation { //kullanıcın kendi konumunu gösteriyorsa onu ellememek için yaparız
            return nil
            
        }
        let reuseId = "pin"
        var pinView = mapView.dequeueReusableAnnotationView(withIdentifier: reuseId) //tekrar kullanılan bir annotation
        if pinView == nil {
            pinView = MKPinAnnotationView(annotation: annotation, reuseIdentifier: reuseId)
            pinView?.canShowCallout = true //annotation un ekstra bir şey göstermesi durumu
            pinView?.tintColor = .red
            let button = UIButton(type: .detailDisclosure)
            pinView?.rightCalloutAccessoryView = button
            
        }else{
            pinView?.annotation = annotation
        }
        return pinView
    }
    //aşağıdaki fonksiyonda pin deki ünleme tıklanınca ne olacağını gösteren bir fonksiyon yazılıyor
    func mapView(_ mapView: MKMapView, annotationView view: MKAnnotationView, calloutAccessoryControlTapped control: UIControl) {
        if secilenIsim != ""{
            //CLGeoCode ları yazılacak -- bir arayüzdür koordinatlar ile isimler arasında belli bağlantılar yapmaya çalışıyor
            var requestLocation = CLLocation(latitude: annotationLatitude, longitude: annotationLongitude)
            CLGeocoder().reverseGeocodeLocation(requestLocation) {(placemarkDizisi, hata) in
                //clousere
                //CLPlacemark--kullanıcın anlayabileceği şekilde oluşturulan bir tanım ve bir cğrafi koordinatın -- adresi, bilgisi gibi
                if let placemarks = placemarkDizisi{
                    if placemarks.count>0 {
                        let yeniPlacemark = MKPlacemark(placemark: placemarks[0])
                        let item = MKMapItem(placemark: yeniPlacemark) // HARİTA ÜZERİNDE KULLANILACAK ÖĞE DEMEK
                        item.name = self.annotationTitle
                        let launchOptions = [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDriving] // anahtar - değer eşleşmesş
                        item.openInMaps(launchOptions: launchOptions) //açma ayarları soruyor ve haritada açtırıyoruz
                        
                    }
                }
                
                
            }
        }
    }
    
    @objc func konumSec(gestureRecognizer : UILongPressGestureRecognizer){
        //gestureRecognizer in kendisine de burdan ulaşmak istiyoruz çünkü KULLANICIN TIKLADIĞI YERİ ORDAN ALACAĞIZ
        
        if gestureRecognizer.state == .began{
            let dokunulanNokta = gestureRecognizer.location(in: mapView)
            let dokunulanKoordinat = mapView.convert(dokunulanNokta, toCoordinateFrom: mapView)
            //noktayı koordinata çevirmek
            
            secilenLatitude = dokunulanKoordinat.latitude // bu değer ataması kullanıcı bir yere tıklayınca yapılacak
            secilenLongitude = dokunulanKoordinat.longitude
            
            //ANNOTATION -- İŞARETLEME
            let annotation = MKPointAnnotation()
            annotation.coordinate = dokunulanKoordinat // dokunulan yer burda gösterilecek diyoruz
            annotation.title = isimTextField.text
            annotation.subtitle = notTextField.text
            mapView.addAnnotation(annotation)
        }
    }
    
    //konumu alınca yazmak için yapıyoruz -- her güncelleme olduğunda haritayı güncelle dedik
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) { //bu bir CLLocationManager dır
        //print(locations[0].coordinate.latitude) // enlem
        //print(locations[0].coordinate.longitude) //boylam
        
        if secilenIsim == "" {
            let location = CLLocationCoordinate2D(latitude: locations[0].coordinate.latitude, longitude: locations[0].coordinate.longitude) //enlem ve boylam ile oluşturulan bir koordinat --
            
            
            let span = MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)// belirtilen bölgenin yükseklik ve genişliği -- büyütüp küçültmeye göre zoom seviyesi değişecek
            let region = MKCoordinateRegion(center: location, span: span)
            mapView.setRegion(region, animated: true)
        }
    }
    
    
    @IBAction func kaydetTiklandi(_ sender: Any) {
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        let context = appDelegate.persistentContainer.viewContext
        
        let yeniYer = NSEntityDescription.insertNewObject(forEntityName: "Yer", into: context)
        
        yeniYer.setValue(isimTextField.text, forKey: "isim")
        yeniYer.setValue(notTextField.text, forKey: "not")
        // seçilen enlem ve boylamı buraya getirecek değişken oluşturmamız gerekiyor
        yeniYer.setValue(secilenLatitude, forKey: "latitude")
        yeniYer.setValue(secilenLongitude, forKey: "longitude")
        yeniYer.setValue(UUID(), forKey: "id")
        
        do{
            try context.save()
            print("Kayıt edildi")
        }catch{
            print("Hata var")
        }
        
        NotificationCenter.default.post(name: NSNotification.Name("yeniYerOlusturuldu"), object: nil)
        navigationController?.popViewController(animated: true) //listvc ye döndürülme işlemi
    }
    
    
}
