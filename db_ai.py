import json
from openai import OpenAI
import os
import sqlite3
from time import time

print("Running Natural Language SQL AI Project...")

fdir = os.path.dirname(__file__)
def getPath(fname):
    return os.path.join(fdir, fname)

# SQLITE
sqliteDbPath = getPath("aidb.sqlite")
setupSqlPath = getPath("set_up.sql")
setupSqlDataPath = getPath("sample_data.sql")

# Erase previous db
if os.path.exists(sqliteDbPath):
    os.remove(sqliteDbPath)

sqliteCon = sqlite3.connect(sqliteDbPath) # create new db
sqliteCursor = sqliteCon.cursor()
with (
    open(setupSqlPath) as setupSqlFile,
    open(setupSqlDataPath) as setupSqlDataFile
):
    setupSqlScript = setupSqlFile.read()
    setupSQlDataScript = setupSqlDataFile.read()

sqliteCursor.executescript(setupSqlScript) # setup tables and keys
sqliteCursor.executescript(setupSQlDataScript) # setup tables and keys

def runSql(query):
    result = sqliteCursor.execute(query).fetchall()
    return result

# OpenAI
configPath = getPath("config.json")
with open(configPath) as configFile:
    config = json.load(configFile)

openAiClient = OpenAI(api_key = config["openaiKey"])
openAiClient.models.list() # check if the key is valid (update in config.json)

def getChatGptResponse(content):
    stream = openAiClient.chat.completions.create(
        model="gpt-4o",
        messages=[{"role": "user", "content": content}],
        stream=True,
    )

    responseList = []
    for chunk in stream:
        if chunk.choices[0].delta.content is not None:
            responseList.append(chunk.choices[0].delta.content)

    result = "".join(responseList)
    return result


# Strategies
zeroShotSqlOnlyRequest = (
    "\nBased on the given sqlite schema, give me a sqlite select statement that answers the question. " 
    "Only respond with sqlite syntax. If there is an error do not explain it!"
)
multiShotSqlOnlyRequest = (
    "\nBased on the sqlite schema and example(s) given, give me a sqlite select statement that "
    "answers the following question. Only respond with sqlite syntax. If there is "
    "an error do not explain it!"
)
strategies = {
    "zero_shot": setupSqlScript + zeroShotSqlOnlyRequest,
    "single_domain_few_shot": (
        setupSqlScript +
        " What are the first names of all students enrolled in the course with course code \"MATH 334\"?" +
        "\nSELECT s.first_name\nFROM Student AS s\nJOIN Enrollment AS e ON s.student_id = e.student_id\nWHERE e.course_code = 'MATH 334'" +
        multiShotSqlOnlyRequest
    )
}

questions = [
     # "Who works on Mondays?",
     # "Who has the highest salary?",
     # "Which lower division tutors have taken MATH 290?",
     # "Do any tutors teach a review during one of their regular shifts?",
     # "Which division has collectively solved more problems (Upper or Lower)?",
     # "Which employee makes the most money on Thursdays and how much do they make?",
     # "Who is the youngest employee that does not work on Monday or Tuesday?",
     # "Which employee has the next birthday and how many days away is it?",
     # "Out of all the employees, who has the highest vowel to consonant ratio in their full name and what is that ratio?"
       "What is the name of the secretary who is enrolled in the most classes and how many classes are they enrolled in?",
       "How many total hours are worked by all employees per week at the Math Lab?",
       "What is the next review being taught, which class does it cover, and what is the name of the tutor teaching it?"
     # "Can you insert good and unique data into my tables?"
]

def sanitizeForJustSql(value):
    gptStartSqlMarker = "```sql"
    gptEndSqlMarker = "```"
    if gptStartSqlMarker in value:
        value = value.split(gptStartSqlMarker)[1]
    if gptEndSqlMarker in value:
        value = value.split(gptEndSqlMarker)[0]
    return value

for strategy in strategies:
    responses = {"strategy": strategy, "prompt_prefix": strategies[strategy]}
    questionResults = []
    print("########################################################################")
    print(f"Running strategy: {strategy}")
    for question in questions:

        print("~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~")
        print("Question:")
        print(question)
        error = "None"
        try:
            getSqlFromQuestionEngineeredPrompt = strategies[strategy] + " " + question
            sqlSyntaxResponse = getChatGptResponse(getSqlFromQuestionEngineeredPrompt)
            sqlSyntaxResponse = sanitizeForJustSql(sqlSyntaxResponse)
            print("\nSQL Syntax Response:")
            print(sqlSyntaxResponse)
            queryRawResponse = str(runSql(sqlSyntaxResponse))
            print("Query Raw Response:")
            print(queryRawResponse)
            friendlyResultsPrompt = (
                "I asked a question: \"" + question +"\" and I queried this database " + setupSqlScript + " with " 
                "this query " + sqlSyntaxResponse + ". The query returned the results data: \""+queryRawResponse+"\". "
                "Could you concisely answer my question using the results data?"
            )
            friendlyResponse = getChatGptResponse(friendlyResultsPrompt)
            print("\nFriendly Response:")
            print(friendlyResponse)
        except Exception as err:
            error = str(err)
            print(err)

        questionResults.append({
            "question": question,
            "sql": sqlSyntaxResponse,
            "queryRawResponse": queryRawResponse,
            "friendlyResponse": friendlyResponse,
            "error": error
        })

    responses["questionResults"] = questionResults

    with open(getPath(f"response_{strategy}_{time()}.json"), "w") as outFile:
        json.dump(responses, outFile, indent = 2)

sqliteCursor.close()
sqliteCon.close()
print("Done!")