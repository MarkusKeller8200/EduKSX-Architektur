<?php

namespace App\Rls;

use Closure;
use Illuminate\Support\Facades\DB;

/** Kontext der Organisation für Row-Level Security: immer in derselben Transaktion wie die Abfragen (SET LOCAL). */
final class OrganizationContext
{
    public static function run(string $organizationId, Closure $work): mixed
    {
        return DB::transaction(function () use ($organizationId, $work): mixed {
            DB::select("select set_config('app.organization_id', ?, true)", [$organizationId]);

            return $work();
        });
    }
}
