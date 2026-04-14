export const handler = async (event, context) => {
  console.log("Lambda triggered!");
  console.log("Event:", JSON.stringify(event, null, 2));
  console.log("Environment variables:", process.env);

  return {
    statusCode: 200,
    body: JSON.stringify({
      message: "Update service Lambda ran successfully",
      timestamp: new Date().toISOString()
    })
  };
};