# Exam-day guide

> Read this the day before. Check the official pages for anything that may have changed:
> [DP-900 study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/dp-900) ·
> [Exam duration and question types](https://learn.microsoft.com/en-us/credentials/support/exam-duration-exam-experience) ·
> [Exam sandbox](https://aka.ms/examdemo).

## The day before

- [ ] Re-read the [Which service?](../content/cheatsheets/which-service.md) sheet and your weakest learning path's cheat sheet.
- [ ] Redo the questions you've marked wrong more than once. Don't start new material.
- [ ] Try the official **exam sandbox** so the question types and navigation aren't a surprise.
- [ ] Online exam: run the system test on the same computer, network and room you'll use. Clear the desk.
- [ ] Test centre: check the address, travel time and the ID rules in your confirmation email.
- [ ] Sleep. A rested brain beats one more hour of cramming.

## During the exam

- **Budget your time.** Fundamentals exams give you 45 minutes, which is a little under a minute a question on our 50-question mocks. If a question takes longer than 90 seconds, choose your best answer, mark it and move on.
- **Read the last sentence first.** It tells you what is being asked.
- **Look for the deciding words:** "real time", "minimal administration", "without moving the data", "structured", "transactional", "analytical". They point to one answer.
- **Eliminate.** Two options are usually clearly wrong. Let the requirement decide between the other two.
- **Yes/No statements:** judge each one on its own. Don't look for a pattern.
- **Answer everything.** There's no penalty for a wrong answer, so never leave a question blank.

## Common traps across DP-900

| If the question says… | Think about… |
|---|---|
| "fields can vary between records" | Semi-structured data, JSON |
| "all or nothing" | Atomicity |
| "read a few columns from huge files" | Parquet |
| "ACID on files in a data lake" | Delta Lake |
| "lift and shift SQL Server with few changes" | SQL Managed Instance |
| "access to the operating system" | SQL Server on an Azure VM |
| "many databases with uneven load" | Elastic pool |
| "real folders and folder permissions" | Data Lake Storage Gen2, hierarchical namespace |
| "globally distributed, milliseconds" | Azure Cosmos DB |
| "existing MongoDB, Cassandra or Gremlin app" | The matching Cosmos DB API |
| "data must not be copied" | OneLake shortcut |
| "as events arrive" | Stream processing: Eventstream, Structured Streaming |
| "trend over time" | Line chart |

## After the exam

- You need 700 out of 1000 to pass. You see the result at the end, and the score report shows how you did in each skill area.
- Passed? Share it, and consider [contributing](../CONTRIBUTING.md) a fix or a question to help the next person.
- Didn't pass? Note the weakest skill area, redo that learning path's lessons and questions, then one fresh mock before you rebook.

---

Part of **DP-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/dp-900](https://aryantripathi.dev/dp-900)
