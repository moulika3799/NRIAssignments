import { useState } from "react";
import "./StudentForm.css";

export default function StudentForm() {
  const [student, setStudent] = useState({
    name: "",
    email: "",
    mobile: "",
    department: "",
    semester: ""
  });

  const [errors, setErrors] = useState({});

  const handleChange = (e) => {
    const { name, value } = e.target;
    setStudent({ ...student, [name]: value });
  };

  const validate = () => {
    const newErrors = {};
    if (!student.name.trim()) newErrors.name = "Name is required";
    if (!student.email.includes("@")) newErrors.email = "Valid email required";
    if (student.mobile.length !== 10) newErrors.mobile = "Mobile must be 10 digits";
    if (!student.department) newErrors.department = "Department is required";
    if (!student.semester) newErrors.semester = "Semester is required";
    return newErrors;
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    const validationErrors = validate();
    if (Object.keys(validationErrors).length > 0) {
      setErrors(validationErrors);
    } else {
      console.log("Form submitted:", student);
      setStudent({ name: "", email: "", mobile: "", department: "", semester: "" });
      setErrors({});
    }
  };

  return (
  <form onSubmit={handleSubmit}>
    <h2>Student Registration</h2>
    <input type="text" name="name" value={student.name} onChange={handleChange} placeholder="Student Name" />
    {errors.name && <p>{errors.name}</p>}

    <input type="email" name="email" value={student.email} onChange={handleChange} placeholder="Email" />
    {errors.email && <p>{errors.email}</p>}

    <input type="text" name="mobile" value={student.mobile} onChange={handleChange} placeholder="Mobile Number" />
    {errors.mobile && <p>{errors.mobile}</p>}

    <select name="department" value={student.department} onChange={handleChange}>
      <option value="">Select Department</option>
      <option value="CSE">CSE</option>
      <option value="ECE">ECE</option>
      <option value="ISE">ISE</option>
    </select>
    {errors.department && <p>{errors.department}</p>}

    <select name="semester" value={student.semester} onChange={handleChange}>
      <option value="">Select Semester</option>
      <option value="3">3</option>
      <option value="5">5</option>
    </select>
    {errors.semester && <p>{errors.semester}</p>}

    <button type="submit">Register</button>
  </form>
);
}