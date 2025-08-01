//
//  UICustomSearchField.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 29/07/25.
//

import UIKit
import Speech

class SearchInputFieldsView: UIView {
    
    lazy var searchView: UIView = {
        let view = UIView()
        view.layer.shadowColor = Constants.shadowColor.withAlphaComponent(0.9).cgColor
        view.layer.shadowOffset = CGSize(width: 0, height: 1.5)
        view.layer.shadowOpacity = Constants.shadowOpacity
        view.layer.shadowRadius = Constants.shadowRadius
        view.backgroundColor = .white
        view.layer.cornerRadius = Constants.cornerRadius
        return view
    }()
    
    lazy var textField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Search relatable contant"
        textField.clearButtonMode = .whileEditing
        textField.borderStyle = .none
        textField.backgroundColor = .white
        textField.keyboardType = .default
        return textField
    }()
    
    lazy var searchIcon: UIImageView = {
        return createIcon(imageName: "magnifyingglass")
    }()
    
    lazy var micIcon: UIImageView = {
        return createIcon(imageName: "mic.fill")
    }()
    
    private lazy var micHintLabel: UILabel = {
        let label = UILabel()
        label.text = "Long press to record"
        label.font = .systemFont(ofSize: 10)
        label.textColor = .black
        label.backgroundColor = .darkGray
        label.textAlignment = .center
        label.layer.cornerRadius = 6
        label.layer.masksToBounds = true
        label.isHidden = true
        return label
    }()
    
    lazy var stackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [searchIcon, textField])
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 10
        return stackView
    }()
    
    private lazy var speechRecognizer = SFSpeechRecognizer(locale: Locale.current)
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private lazy var audioEngine = AVAudioEngine()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    private func setupView() {
        addSubview(searchView)
        searchView.addSubview(stackView)
        searchView.addSubview( micIcon)
        searchView.addSubview(micHintLabel)
        setupConstraints()
        addGestures()
    }
    
    private func setupConstraints() {
//        searchView.edges == self.edges
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        micIcon.translatesAutoresizingMaskIntoConstraints = false
        micHintLabel.translatesAutoresizingMaskIntoConstraints = false
        searchView.translatesAutoresizingMaskIntoConstraints = false
        

        
        NSLayoutConstraint.activate([
            
            searchView.topAnchor.constraint(equalTo: topAnchor),
            searchView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            searchView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            searchView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            
            stackView.leadingAnchor.constraint(equalTo: searchView.leadingAnchor, constant: 10),
            stackView.trailingAnchor.constraint(equalTo: micIcon.leadingAnchor, constant: 10),
//            stackView.topAnchor.constraint(equalTo: searchView.topAnchor, constant: 5),
            stackView.bottomAnchor.constraint(equalTo: searchView.bottomAnchor, constant: 5),
            
            searchIcon.widthAnchor.constraint(equalToConstant: 26),
            searchIcon.heightAnchor.constraint(equalToConstant: 26),
            
            textField.heightAnchor.constraint(equalToConstant: 40),
            textField.topAnchor.constraint(equalTo: searchView.topAnchor, constant: 5),
            
            micIcon.trailingAnchor.constraint(equalTo: searchView.trailingAnchor, constant: -15),
            micIcon.topAnchor.constraint(equalTo: searchView.topAnchor, constant: 5),
            micIcon.widthAnchor.constraint(equalToConstant: 35),
            micIcon.heightAnchor.constraint(equalToConstant: 35),
            
            micHintLabel.trailingAnchor.constraint(lessThanOrEqualTo: safeAreaLayoutGuide.trailingAnchor, constant: 10),
            micHintLabel.bottomAnchor.constraint(equalTo: micIcon.topAnchor, constant: -10),
            micHintLabel.heightAnchor.constraint(equalToConstant: 23),
            micHintLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 135)
            

        ])
    }
    
    private func addGestures() {
        let searchTapGesture = UITapGestureRecognizer(target: self, action: #selector(searchIconTapped))
        searchIcon.addGestureRecognizer(searchTapGesture)
        
        let micTapGesture = UITapGestureRecognizer(target: self, action: #selector(micIconTapped))
        micIcon.addGestureRecognizer(micTapGesture)
        
        let micLongPressGesture = UILongPressGestureRecognizer(target: self, action: #selector(micIconLongPressed))
        micLongPressGesture.minimumPressDuration = Constants.micLongPressDuration
        micIcon.addGestureRecognizer(micLongPressGesture)
        
        micTapGesture.require(toFail: micLongPressGesture)
    }
    
    @objc private func searchIconTapped() {
        self.textField.delegate?.textFieldDidEndEditing?(self.textField)
    }
    
    @objc private func micIconTapped() {
        showMicHintMessage()
    }
    
    @objc private func micIconLongPressed(_ gestureRecognizer: UILongPressGestureRecognizer) {
        switch gestureRecognizer.state {
        case .began:
//            micHintLabel.text = "Recording"
            micHintLabel.isHidden = true
            handleMicIconAnimation(isRecording: true)
//            Utility().showToast(message: "startRecordingMessage")
            startSpeechRecognition()
            textField.endEditing(true)

        case .ended, .cancelled:
            micHintLabel.isHidden = true
            handleMicIconAnimation(isRecording: false)
//            Utility().showToast(message: "endRecordingMessage")
            stopSpeechRecognition()
            textField.clearButtonMode = .whileEditing

        default:
            break
        }
    }
    
    // MARK: - Hint Label
    private func showMicHintMessage() {
        micHintLabel.text = "Long press to record"
        micHintLabel.isHidden = false
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [weak self] in
            guard let self = self else { return }
            if self.micHintLabel.text == "Long press to record" {
                self.micHintLabel.isHidden = true
            }
        }
    }
    
    private func hideMicHintMessage() {
        micHintLabel.isHidden = true
    }
    
    // MARK: - Mic Animation
    func handleMicIconAnimation(isRecording: Bool) {
        UIView.animate(withDuration: 0.2) {
            self.micIcon.backgroundColor = isRecording ? Constants.shadowColor.withAlphaComponent(0.0) : .clear
            self.micIcon.transform = isRecording ? CGAffineTransform(scaleX: 1.8, y: 1.8) : .identity
        }
    }
    func requestSpeechAuthorization() {
        SFSpeechRecognizer.requestAuthorization { authStatus in
            DispatchQueue.main.async {
                switch authStatus {
                case .authorized:
                    break
                case .denied, .restricted, .notDetermined:
                    break
                @unknown default:
                    break
                }
            }
        }
    }
    
    private func startSpeechRecognition() {
        if recognitionTask != nil {
            recognitionTask?.cancel()
            recognitionTask = nil
        }
        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setCategory(.record, mode: .measurement, options: .duckOthers)
            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
        } catch { return }

        recognitionRequest = SFSpeechAudioBufferRecognitionRequest()
        guard let recognitionRequest = recognitionRequest else { return }
        
        recognitionRequest.shouldReportPartialResults = true
        recognitionTask = speechRecognizer?.recognitionTask(with: recognitionRequest) { result, error in
            if let result = result {
                self.textField.text = result.bestTranscription.formattedString
                self.textField.delegate?.textFieldDidEndEditing?(self.textField)
            }
            if error != nil || result?.isFinal == true {
                self.stopSpeechRecognition()
            }
        }

        let inputNode = audioEngine.inputNode
        inputNode.removeTap(onBus: 0)
        let recordingFormat = inputNode.outputFormat(forBus: 0)
        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { buffer, _ in
            self.recognitionRequest?.append(buffer)
        }

        audioEngine.prepare()
        do {
            try audioEngine.start()
        } catch { }
    }

    private func stopSpeechRecognition() {
        audioEngine.stop()
        recognitionRequest?.endAudio()
        recognitionTask = nil
    }
    
    private func createIcon(imageName: String) -> UIImageView {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: imageName)
        imageView.tintColor = .lightGray
        imageView.contentMode = .scaleAspectFit
        imageView.isUserInteractionEnabled = true
        return imageView
    }
}

enum Constants {
    static let micLongPressDuration: CFTimeInterval = 0.5
    static let shadowColor: UIColor = .lightGray
    static let shadowOpacity: Float = 1
    static let shadowRadius: CGFloat = 1.5
    static let cornerRadius: CGFloat = 10
    static let toastBackgroundColor: UIColor = UIColor.black.withAlphaComponent(0.8)
    static let toastTextColor: UIColor = .white
}

