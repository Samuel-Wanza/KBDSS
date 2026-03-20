from flask import Flask, request, render_template
from pyswip import Prolog

app = Flask(__name__)
prolog = Prolog()
prolog.consult("knowledge.pl")

@app.route('/', methods=['GET', 'POST'])
def index():
    results = []
    if request.method == 'POST':
        budget = request.form['budget']
        interest = request.form['interest']
        days = request.form['days']

        # Query all ranked results
        query = f"ranked_recommendations({budget}, {interest}, {days}, X)"
        answers = list(prolog.query(query))

        if answers and answers[0]['X']:
            # X is a list of (Score, Name) pairs from Prolog
            results = [
                {'name': str(name).replace('_', ' ').title(), 'score': score}
                for score, name in answers[0]['X']
            ]

    return render_template('index.html', results=results)

if __name__ == '__main__':
    app.run(debug=True)
