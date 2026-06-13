from flask import Flask, render_template, request

app = Flask(__name__)

# Sample learning materials database
learning_materials = {
    "python": [
        {
            "title": "Python for Beginners",
            "link": "https://www.youtube.com/watch?v=rfscVS0vtbw"
        },
        {
            "title": "Python Official Documentation",
            "link": "https://docs.python.org/3/"
        }
    ],
    
    "machine learning": [
        {
            "title": "Machine Learning Full Course",
            "link": "https://www.youtube.com/watch?v=GwIo3gDZCVQ"
        },
        {
            "title": "Scikit-Learn Documentation",
            "link": "https://scikit-learn.org/"
        }
    ],

    "web development": [
        {
            "title": "HTML & CSS Crash Course",
            "link": "https://www.youtube.com/watch?v=UB1O30fR-EE"
        },
        {
            "title": "JavaScript Tutorial",
            "link": "https://javascript.info/"
        }
    ]
}

@app.route('/')
def home():
    return render_template('index.html')

@app.route('/recommend', methods=['POST'])
def recommend():
    topic = request.form['topic'].lower()

    recommendations = learning_materials.get(topic, [])

    return render_template(
        'recommendations.html',
        topic=topic,
        recommendations=recommendations
    )

if __name__ == '__main__':
    app.run(debug=True)
