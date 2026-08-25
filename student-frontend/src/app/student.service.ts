import { HttpClient, HttpParams } from '@angular/common/http';
import { Injectable, inject } from '@angular/core';
import { Observable } from 'rxjs';
import { environment } from '../environments/environment';

export interface Student {
  id: number;
  name: string;
  active: boolean;
  description: string;
}

export interface CreateStudent {
  name: string;
  description: string;
  active: boolean;
}

@Injectable({
  providedIn: 'root'
})
export class StudentService {
  private readonly http = inject(HttpClient);
  private readonly apiUrl = environment.apiUrl;

  getStudents(): Observable<Student[]> {
    return this.http.get<Student[]>(`${this.apiUrl}/students`);
  }

  getActiveStudents(): Observable<Student[]> {
    const params = new HttpParams().set('active', 'true');
    return this.http.get<Student[]>(`${this.apiUrl}/students`, { params });
  }

  createStudent(student: CreateStudent): Observable<Student> {
    return this.http.post<Student>(`${this.apiUrl}/students`, student);
  }
}
