from flask import Flask , request , jsonify , send_file

app = Flask(__name__)

@app.route('/google')
def google():
    google = {
        "logos" : {
            "google" : "D:\DartAndFlutterDevelopment\projects\setuone\lib\api_s\logos\google.png" ,
            "gmail" : "D:\DartAndFlutterDevelopment\projects\setuone\lib\api_s\logos\gmail_icon__2020__svg.png" ,
            "drive" : "D:\DartAndFlutterDevelopment\projects\setuone\lib\api_s\logos\google_drive_icon__2020__svg.png" ,
        } ,
        "links" : {
            "google" : "https://www.google.com/?authuser=0" ,
            "gmail" : "https://mail.google.com/mail/?authuser=0" ,
            "drive" : "https://drive.google.com/?authuser=0" ,
        }
    }

    return google

if __name__ == "__main__":
    app.run(host = "0.0.0.0" , port = 5000)