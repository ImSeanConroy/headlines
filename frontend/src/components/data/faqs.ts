export interface Faq {
    question: string;
    answer: string;
}

export const faqs: Faq[] = [
    {
        question: "How are the top 6 news stories selected?",
        answer: "Stories are selected based on their global importance, potential impact, reliability of reporting, and significance across areas such as politics, security, economics, and society."
    },
    {
        question: "How often are the news summaries updated?",
        answer: "The top 6 news summaries are updated once every 24 hours, providing a fresh overview of the most important global developments each day."
    },
    {
        question: "How does the app decide which stories are most important?",
        answer: "The app evaluates major events based on factors such as worldwide impact, level of public interest, geopolitical importance, and ongoing consequences."
    },
    {
        question: "Are the news summaries written by AI?",
        answer: "AI is used to analyse and summarise complex news events into concise briefings while preserving the key facts and context of each story."
    },
    {
        question: "Where does the app get its news information?",
        answer: "The app analyses information from trusted news sources and focuses on identifying the most relevant and significant global events."
    },
    {
        question: "How accurate are the news summaries?",
        answer: "The summaries are designed to provide a clear overview of major events using available reporting and verified information from reliable sources."
    },
    {
        question: "Can I choose which topics or regions are included?",
        answer: "The app focuses on the most important global stories, with future updates potentially allowing users to personalise topics, regions, or interests."
    },
    {
        question: "What do the impact levels mean?",
        answer: "Impact levels highlight the significance of each story, helping users quickly understand which events may have the greatest global consequences."
    },
    {
        question: "Why are only six stories shown?",
        answer: "The app is designed to provide a concise daily briefing by focusing on the six most important stories rather than overwhelming users with a large number of headlines."
    },
    {
        question: "When does the daily news update become available?",
        answer: "A new set of summaries is generated every 24 hours, giving users a refreshed snapshot of the world's most important events each day."
    }
];
