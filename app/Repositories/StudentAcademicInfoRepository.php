<?php

namespace App\Repositories;

use App\Models\StudentAcademicInfo;

class StudentAcademicInfoRepository {
    public function store($request, $student_id) {
        try {
            StudentAcademicInfo::create([
                'student_id'        => $student_id,
                'board_reg_no'      => $request['board_reg_no'] ?? null,
                'aiou_roll_number' => $request['aiou_roll_number'] ?? null,
                'aiou_registration_number' => $request['aiou_registration_number'] ?? null,
                'program' => $request['program'] ?? null,
                'semester' => $request['semester'] ?? null,
                'subject_code' => $request['subject_code'] ?? null,
            ]);
        } catch (\Exception $e) {
            throw new \Exception('Failed to create Student academic information. '.$e->getMessage());
        }
    }
}