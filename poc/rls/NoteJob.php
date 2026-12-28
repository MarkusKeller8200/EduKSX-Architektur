<?php

namespace App\Rls;

use Closure;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\DB;

/** R4: Job einer Organisation; die Job-Middleware setzt den Kontext aus der Nutzlast. Ohne Organisation: kein Kontext. */
final class NoteJob implements ShouldQueue
{
    use Queueable;

    public function __construct(public ?string $organizationId) {}

    public function middleware(): array
    {
        return $this->organizationId === null ? [] : [new class
        {
            public function handle(NoteJob $job, Closure $next): void
            {
                OrganizationContext::run((string) $job->organizationId, fn () => $next($job));
            }
        }];
    }

    public function handle(): void
    {
        // absichtlich ohne Scope im Code
        $rows = DB::table('notes')->selectRaw('organization_id, count(*) as n')->groupBy('organization_id')->get();
        DB::table('results')->insert([
            'kind' => 'job', 'expected' => $this->organizationId,
            'own_rows' => $rows->where('organization_id', $this->organizationId)->sum('n'),
            'foreign_rows' => $rows->where('organization_id', '!=', $this->organizationId)->sum('n'),
        ]);
    }
}
