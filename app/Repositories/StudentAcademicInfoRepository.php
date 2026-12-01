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

    /**
     * Update AIOU fields while retaining existing academic identifiers.
     * Maujooda academic record ko delete ya recreate nahi karte.
     */
    public function update($request, $student_id) {
        try {
            $info = StudentAcademicInfo::firstOrNew(['student_id' => $student_id]);
            $info->aiou_roll_number = $request['aiou_roll_number'] ?? null;
            $info->aiou_registration_number = $request['aiou_registration_number'] ?? null;
            $info->program = $request['program'] ?? null;
            $info->semester = $request['semester'] ?? null;
            $info->subject_code = $request['subject_code'] ?? null;
            $info->save();
        } catch (\\Exception $e) {
            throw new \\Exception('Failed to update AIOU academic information. '.$e->getMessage());
        }
    }
}