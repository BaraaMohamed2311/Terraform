
const sharp = require("sharp");
const { S3Client, GetObjectCommand, PutObjectCommand, DeleteObjectCommand } = require("@aws-sdk/client-s3");
const { SNSClient , PublishCommand} = require("@aws-sdk/client-sns");

const success_params = {
  success: true, 
  message: "Image resized successfully!",
};

const fail_params = {
  success: false, 
  message: "Image resizing failed!",
};

const s3 = new S3Client();
const sns = new SNSClient();

 async function resizeImage(srcPath, width, height) {
     try {
        return await sharp(srcPath)
            .resize(width, height)
            .toBuffer(); 

    } catch (err) {
        console.error(' Failed to resize image:', err);
    }
}

const readableStreamToBuffer = async (stream) => {
  const chunks = [];
  for await (const chunk of stream) {
    chunks.push(chunk);
  }
  return Buffer.concat(chunks);
};


  // Step 1: Import the Image
  const Resizer = async (key, bucket) => {

  try {
    const path = require('path');
    // Step 1: get the Image
    const getCmd = new GetObjectCommand({ Bucket: bucket, Key: key });
    const imageObj = await s3.send(getCmd);
    const resizeValuesObj =JSON.parse(imageObj.Metadata.resize) ;
    const width = parseInt(resizeValuesObj.width);
    const height = parseInt(resizeValuesObj.height);
    console.log("width", width , "height", height, "imageObj.Metadata",imageObj.Metadata);
// Convert Readable Stream to Buffer
    const imageBuffer = await readableStreamToBuffer(imageObj.Body);
    
  // Step 2: Resize Image
  const resizedImg = await resizeImage(imageBuffer, width, height);
  // Step 3: Upload the Resized Image
  const newKey = path.join("resized", 'resized_' + path.basename(key));
  console.log("newKey", newKey);
  await s3.send(new PutObjectCommand({
      Bucket: bucket,
      Key: newKey,
      Body: resizedImg,
      ContentType: imageObj.ContentType
    }));
  // Step 4: Delete the Original Image
  await s3.send(new DeleteObjectCommand({ Bucket: bucket, Key: key }));

  const command = new PublishCommand({
    Message: JSON.stringify(success_params),
    TopicArn: process.env.aws_sns_topic_arn
  });
  await sns.send(command);
  
  } catch (err) {
  const command = new PublishCommand({
    Message: JSON.stringify(fail_params),
    TopicArn: process.env.aws_sns_topic_arn
  });
  await sns.send(command);
  return console.error("Cannot create signed URL!", err);
  }

  }
// Run Application
exports.handler = async (event) => {
  if (!event.Records || event.Records.length === 0) {
    console.error('No records found in the event');
    return;
  }
  const key = decodeURIComponent(event.Records[0].s3.object.key.replace(/\+/g, ' '));
  const bucket = event.Records[0].s3.bucket.name;
  if (!key) {
    console.error('No key found in the event');
    return;
  }

  await Resizer(key,bucket);

  


}
