import UIKit

class AdviceViewController: UIViewController {

    
    @IBOutlet weak var adviceTextLabel: UILabel!
    
    
    var bmiValue: Float = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        adviceTextLabel.text = longAdvice(for: bmiValue)
    }

    private func longAdvice(for bmi: Float) -> String {
        switch bmi {
        case ..<18.5:
            return """
            Your BMI suggests that you may be underweight. This can sometimes indicate that your body is not receiving enough calories or essential nutrients to maintain optimal health. Being underweight may affect your immune system, energy levels, and overall physical strength.
            
            Consider gradually increasing your daily caloric intake with nutrient-dense foods such as lean proteins, whole grains, healthy fats (like nuts and avocado), and a variety of fruits and vegetables. Eating regular meals and snacks throughout the day can help maintain stable energy levels.

            Strength training exercises may help build healthy muscle mass. Make sure you are getting adequate sleep and staying well hydrated.

            If you are experiencing symptoms such as persistent fatigue, dizziness, hair loss, or unintentional weight loss, it is recommended to consult a healthcare professional for further evaluation.
"""
                                                                                
        case 18.5..<25:
            return """
Your BMI falls within the healthy range. This generally indicates that your body weight is appropriate for your height.

To maintain your current health, continue following a balanced diet rich in vegetables, fruits, lean proteins, and whole grains. Regular physical activity — such as walking, cycling, swimming, or strength training — helps support cardiovascular health and muscle tone.

Aim for at least 150 minutes of moderate exercise per week. Prioritize quality sleep (7–9 hours per night), manage stress effectively, and stay properly hydrated.

Regular health check-ups and mindful lifestyle habits will help you maintain long-term well-being.

"""
        case 25..<30:
            return """
Your BMI indicates that you may be overweight. Carrying excess weight can increase the risk of cardiovascular disease, high blood pressure, and type 2 diabetes over time.

Instead of making drastic changes, focus on small and sustainable improvements. Reduce portion sizes, limit sugary drinks and processed foods, and increase your daily physical activity. Even 30–45 minutes of brisk walking per day can significantly improve overall health.

Consistency is key. Building healthier habits gradually can lead to long-term positive results without unnecessary stress on your body.

If you have concerns about your weight or related health conditions, consider speaking with a healthcare professional.
"""
        default:
            return """
Your BMI falls within the obesity range. This may increase the risk of serious health conditions such as heart disease, diabetes, joint problems, and metabolic disorders.

It is important to adopt a structured and realistic approach to improving your health. Start with low-impact physical activities such as walking or swimming and gradually increase intensity as your fitness improves.

Focus on improving the quality of your diet by increasing fiber-rich foods, vegetables, and lean proteins, while reducing high-calorie and highly processed foods.

Consulting a healthcare provider or registered dietitian can help you create a safe and personalized health plan.
"""
        }
    }

    @IBAction func backToCalculationsPressed(_ sender: UIButton) {
        dismiss(animated: true)

    }
}
