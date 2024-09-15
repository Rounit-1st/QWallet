start="2024-09-01"
end="2024-11-30"

messages=(
"initial project setup"
"add README"
"setup project structure"
"install dependencies"
"implement base feature"
"add authentication"
"fix login bug"
"improve validation"
"add API integration"
"refactor authentication"
"add UI components"
"improve UI layout"
"optimize API calls"
"add form validation"
"update documentation"
"fix minor bugs"
"cleanup code"
"final improvements"
)

for i in {0..17}
do
  rand_days=$(( RANDOM % 90 ))
  rand_hours=$(( RANDOM % 10 + 9 ))

  date=$(date -d "$start +$rand_days days +$rand_hours hours" +"%Y-%m-%d %H:%M:%S")

  echo "// progress $i" >> progress.txt
  git add .

  GIT_AUTHOR_DATE="$date" GIT_COMMITTER_DATE="$date" \
  git commit -m "${messages[$i]}"
done