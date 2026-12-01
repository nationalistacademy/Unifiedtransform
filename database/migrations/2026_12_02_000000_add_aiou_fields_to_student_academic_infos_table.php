<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddAiouFieldsToStudentAcademicInfosTable extends Migration
{
    /**
     * Add optional AIOU profile fields without changing existing records.
     * Purane board_reg_no aur student_id data ko barqarar rakhein.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('student_academic_infos', function (Blueprint $table) {
            $table->string('aiou_roll_number')->nullable();
            $table->string('aiou_registration_number')->nullable();
            $table->string('program')->nullable();
            $table->string('semester')->nullable();
            $table->string('subject_code')->nullable();
        });
    }

    /**
     * Roll back only the fields introduced by this migration.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('student_academic_infos', function (Blueprint $table) {
            $table->dropColumn([
                'aiou_roll_number',
                'aiou_registration_number',
                'program',
                'semester',
                'subject_code',
            ]);
        });
    }
}
