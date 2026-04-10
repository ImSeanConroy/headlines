export const handler = async (event) => {
  const data = {
    outlook: {
      headlineLines: ["stronger", "than"],
      date: "Wednesday 1st April, 2026",
      description:
        "Markets remain steady while geopolitical tensions and macroeconomic signals continue to shape investor sentiment.",
    },
    reports: [
      {
        id: "1",
        headline: "Massive Earthquake Rocks Turkey and Syria",
        description:
          "Lorem ipsum dolor sit amet consectetur adipisicing elit. Dignissimos labore omnis eaque impedit illo itaque. Dignissimos consectetur adipisicing labore omnis eaque impedit illo itaque.",
        impact: "high",
      },
      {
        id: "2",
        headline: "Conflict Escalates in Eastern Ukraine",
        description:
          "Lorem ipsum dolor sit amet consectetur adipisicing elit. Dignissimos labore omnis eaque impedit illo itaque. Dignissimos consectetur adipisicing labore omnis eaque impedit illo itaque.",
        impact: "high",
      },
      {
        id: "3",
        headline: "Major Floods Submerge Parts of India",
        description:
          "Lorem ipsum dolor sit amet consectetur adipisicing elit. Dignissimos labore omnis eaque impedit illo itaque. Dignissimos consectetur adipisicing labore omnis eaque impedit illo itaque.",
        impact: "medium",
      },
      {
        id: "4",
        headline: "Terror Attack at Market in Nairobi",
        description:
          "Lorem ipsum dolor sit amet consectetur adipisicing elit. Dignissimos labore omnis eaque impedit illo itaque. Dignissimos consectetur adipisicing labore omnis eaque impedit illo itaque.",
        impact: "medium",
      },
      {
        id: "5",
        headline: "Wildfires Rage Across California",
        description:
          "Lorem ipsum dolor sit amet consectetur adipisicing elit. Dignissimos labore omnis eaque impedit illo itaque. Dignissimos consectetur adipisicing labore omnis eaque impedit illo itaque.",
        impact: "low",
      },
      {
        id: "6",
        headline: "Major Floods Submerge Parts of India",
        description:
          "Lorem ipsum dolor sit amet consectetur adipisicing elit. Dignissimos labore omnis eaque impedit illo itaque. Dignissimos consectetur adipisicing labore omnis eaque impedit illo itaque.",
        impact: "medium",
      },
    ],
  };

  return {
    statusCode: 200,
    headers: {
      "Content-Type": "application/json",
    },
    body: JSON.stringify(data),
  };
};
