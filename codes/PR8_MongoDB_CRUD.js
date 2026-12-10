use CollegeDB;

db.createCollection("Students");

db.Students.insertOne({
    Roll_No: 1,
    Name: "Amit",
    Age: 20,
    City: "Pune",
    Marks: 85
});

db.Students.insertMany([
    {
        Roll_No: 2,
        Name: "Rahul",
        Age: 21,
        City: "Mumbai",
        Marks: 75
    },
    {
        Roll_No: 3,
        Name: "Priya",
        Age: 20,
        City: "Pune",
        Marks: 90
    },
    {
        Roll_No: 4,
        Name: "Sneha",
        Age: 22,
        City: "Nashik",
        Marks: 65
    },
    {
        Roll_No: 5,
        Name: "Neha",
        Age: 19,
        City: "Mumbai",
        Marks: 95
    }
]);

db.Students.find();

db.Students.find().pretty();

db.Students.find({ Name: "Amit" });

db.Students.find({ Marks: { $gt: 80 } });

db.Students.find({ Marks: { $lt: 80 } });

db.Students.find({ Marks: { $gte: 85 } });

db.Students.find({
    $and: [
        { City: "Pune" },
        { Marks: { $gt: 80 } }
    ]
});

db.Students.find({
    $or: [
        { City: "Pune" },
        { City: "Mumbai" }
    ]
});

db.Students.find({
    City: { $ne: "Pune" }
});

db.Students.updateOne(
    { Roll_No: 1 },
    { $set: { Marks: 90 } }
);

db.Students.updateMany(
    { City: "Mumbai" },
    { $set: { City: "Pune" } }
);

db.Students.replaceOne(
    { Roll_No: 4 },
    {
        Roll_No: 4,
        Name: "Sneha",
        Age: 22,
        City: "Pune",
        Marks: 80
    }
);

db.Students.deleteOne({ Roll_No: 5 });

db.Students.deleteMany({ Marks: { $lt: 70 } });

db.Students.countDocuments();

db.Students.find().sort({ Marks: 1 });

db.Students.find().sort({ Marks: -1 });

db.Students.find().limit(3);

db.Students.find();
