
//  LoginVC.swift
//  Florify
//  Created by Umar on 9/4/25.

import UIKit
import AuthenticationServices
import GoogleSignIn
import FirebaseCore
import FirebaseAuth

class LoginVC: UIViewController {

    @IBOutlet weak var messageLbl: UILabel!
    
    @IBOutlet weak var termsLbl: UILabel!
    
    private let signInbutton = ASAuthorizationAppleIDButton()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationAppreance()
        messageLbl.textColor = Constants.Colors.textSecondary
        configureTermsLabel()
        addTapToTermsLabel()
    }

    @objc func skipTapped() {
        
        if let appDelegate = UIApplication.shared.delegate as? AppDelegate,
           let window = appDelegate.window {
            window.rootViewController = TabbarDM()
            window.makeKeyAndVisible()
        }
        
    }
    
    
    @objc private func handleTermsTap(_ gesture: UITapGestureRecognizer) {
           guard let text = termsLbl.attributedText?.string else { return }

           let termsRange = (text as NSString).range(of: "Terms of Use")
           let privacyRange = (text as NSString).range(of: "Privacy Policy")

           // Label layouti yangilanganiga ishonch hosil qilamiz
           termsLbl.layoutIfNeeded()

           let point = gesture.location(in: termsLbl)
           if let index = characterIndex(in: termsLbl, at: point) {
               if NSLocationInRange(index, termsRange) {
                   openLink("https://assetsy.com/terms")
               } else if NSLocationInRange(index, privacyRange) {
                   openLink("https://assetsy.com/privacy")
               }
           }
        
       }
    
   
    
    @IBAction func googleBtnPressed(_ sender: Any) {
        
          googleSignIn()

    }
    
    
    
    
    @IBAction func appleBtnPressed(_ sender: Any) {
      
        appleSignIn()
        
    }
    
    
}

//Bu yerda men Google va Apple sign in uchun 2 ta funksiya yaratib oldim.
extension LoginVC{
    func googleSignIn(){
        
        guard let clientID = FirebaseApp.app()?.options.clientID else { return }
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config

        GIDSignIn.sharedInstance.signIn(withPresenting: self) { result, error in
            if let error = error {
                print("Google Sign-In error: \(error.localizedDescription)")
                return
            }
            guard let user = result?.user,
                  let idToken = user.idToken?.tokenString else { return }

           

            let accessToken = user.accessToken.tokenString
            let credential = GoogleAuthProvider.credential(withIDToken: idToken,
                                                           accessToken: accessToken)
            
            
        
            print("\(accessToken) 😴😴😴😴😴😴 \(idToken)")

            
           
            
        }
        
        
   

    }
    
    
    
    //Sign In with Apple uchun menga sotib olingan akkount kerak ekan o'shanda ishlar ekan. Menda hozir bunday imkoniyat yo'qligi uchun men faqat Google Sign indan foydalanayabman holos
    func appleSignIn(){
        
        
        let provider = ASAuthorizationAppleIDProvider()
        let request = provider.createRequest()
        request.requestedScopes = [.fullName, .email]
        
        let controller = ASAuthorizationController(authorizationRequests: [request])
        controller.delegate = self
        controller.presentationContextProvider = self
        controller.performRequests()
        
    }
}


extension LoginVC: ASAuthorizationControllerDelegate{
    
    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: any Error) {
        print("Error😩\(error)")
    }
    
    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        
        switch authorization.credential{
        case let credentals as ASAuthorizationAppleIDCredential:
            let nam = credentals.fullName?.givenName
            let sur = credentals.fullName?.givenName
            let email = credentals.email
            
            print("Name: \(String(describing: nam)) + \(String(describing: sur)) + \(String(describing: email)) 😩😩😩😩😩")
            break
        default:
            break
        }
    }
    
    
}


extension LoginVC: ASAuthorizationControllerPresentationContextProviding{
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return view.window!
    }
    
}


//Bu yerda navigation saqlanadi
extension LoginVC{
    
    func navigationAppreance(){
        self.navigationItem.hidesBackButton = true
            
        title = "WELCOME"

        let skipButton = UIBarButtonItem(title: "Skip   ",
                                             style: .plain,
                                             target: self,
                                             action: #selector(skipTapped))
        skipButton.tintColor = .black
            
        navigationItem.rightBarButtonItem = skipButton
        self.navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    private func configureTermsLabel() {
        termsLbl.numberOfLines = 0
        termsLbl.isUserInteractionEnabled = true

           let full = "By continuing, you agree to Assetsy’s Terms of Use and Privacy Policy"
           let attr = NSMutableAttributedString(string: full)

           // 🔹 Bazaviy rang (#757E9A) — xohlasang .black ham bo‘lishi mumkin
           attr.addAttribute(.foregroundColor, value: UIColor(hex: "#757E9A"), range: NSRange(location: 0, length: full.count))

           // 🔹 Link bo‘ladigan so‘zlar (ko‘k)
           if let r1 = full.range(of: "Terms of Use") {
               attr.addAttribute(.foregroundColor, value: UIColor.systemBlue, range: NSRange(r1, in: full))
           }
           if let r2 = full.range(of: "Privacy Policy") {
               attr.addAttribute(.foregroundColor, value: UIColor.systemBlue, range: NSRange(r2, in: full))
           }

        termsLbl.attributedText = attr
       }

    private func addTapToTermsLabel() {
           let tap = UITapGestureRecognizer(target: self, action: #selector(handleTermsTap(_:)))
        termsLbl.addGestureRecognizer(tap)
       }

    
    
    
    
    private func openLink(_ urlString: String) {
           guard let url = URL(string: urlString) else { return }
           UIApplication.shared.open(url)
       }

       /// UILabel ichida bosilgan belgining indeksini topish (NSLayoutManager yordamida)
       private func characterIndex(in label: UILabel, at point: CGPoint) -> Int? {
           guard let attributed = label.attributedText else { return nil }

           let textStorage = NSTextStorage(attributedString: attributed)
           let layoutManager = NSLayoutManager()
           let textContainer = NSTextContainer(size: label.bounds.size)

           textContainer.lineFragmentPadding = 0
           textContainer.maximumNumberOfLines = label.numberOfLines
           textContainer.lineBreakMode = label.lineBreakMode

           layoutManager.addTextContainer(textContainer)
           textStorage.addLayoutManager(layoutManager)

           // UILabel matni yuqoridan boshlanishini ta’minlash
           let glyphIndex = layoutManager.glyphIndex(for: point, in: textContainer)
           return layoutManager.characterIndexForGlyph(at: glyphIndex)
       }
}



