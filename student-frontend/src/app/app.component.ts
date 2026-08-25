import { CommonModule } from '@angular/common';
import { Component, OnInit, inject } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { FormBuilder, ReactiveFormsModule, Validators } from '@angular/forms';
import { HttpErrorResponse } from '@angular/common/http';
import { StudentService } from './student.service';

interface Student {
  id: number;
  name: string;
  active: boolean;
  description: string;
}

interface CreateStudent {
  name: string;
  description: string;
  active: boolean;
}

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [CommonModule, FormsModule, ReactiveFormsModule],
  templateUrl: './app.component.html',
  styleUrl: './app.component.css'
})
export class AppComponent implements OnInit {
  private readonly studentService = inject(StudentService);
  private readonly formBuilder = inject(FormBuilder);

  students: Student[] = [];
  availableStudents: Student[] = [];
  selectedStudents: Student[] = [];
  selectedStudentId = '';
  errors: string[] = [];

  studentForm = this.formBuilder.nonNullable.group({
    name: ['', [Validators.required]],
    description: ['', [Validators.required]],
    active: [true]
  });

  get selectedStudent(): Student | undefined {
    const id = Number(this.selectedStudentId);
    return this.selectedStudents.find((student) => student.id === id);
  }

  ngOnInit(): void {
    this.studentService.getStudents().subscribe({
      next: (students) => {
        this.students = students;
        this.availableStudents = students.filter((student) => student.active);
      },
      error: () => {
        this.errors = ['No se pudieron cargar los alumnos.'];
      }
    });
  }

  addToSelected(student: Student): void {
    const alreadySelected = this.selectedStudents.find((item) => item.id === student.id);

    if (alreadySelected) {
      return;
    }

    this.selectedStudents = [...this.selectedStudents, student];
    this.availableStudents = this.availableStudents.filter((item) => item.id !== student.id);
    this.selectedStudentId = String(student.id);
  }

  sortStudents(): void {
    this.students = [...this.students].sort((a, b) => a.name.localeCompare(b.name));
  }

  submit(): void {
    this.errors = [];

    if (this.studentForm.invalid) {
      this.studentForm.markAllAsTouched();
      return;
    }

    const student: CreateStudent = this.studentForm.getRawValue();

    this.studentService.createStudent(student).subscribe({
      next: (createdStudent) => {
        this.students = [...this.students, createdStudent];

        if (createdStudent.active) {
          this.availableStudents = [...this.availableStudents, createdStudent];
        }

        this.studentForm.reset({
          name: '',
          description: '',
          active: true
        });
      },
      error: (error: HttpErrorResponse) => {
        if (error.status === 400 && Array.isArray(error.error?.errors)) {
          this.errors = error.error.errors;
          return;
        }

        this.errors = ['No se pudo agregar el alumno.'];
      }
    });
  }
}
