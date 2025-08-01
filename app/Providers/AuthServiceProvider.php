<?php

namespace App\Providers;

use Illuminate\Foundation\Support\Providers\AuthServiceProvider as ServiceProvider;
use Illuminate\Support\Facades\Gate;
use App\Models\User;

// users.role の値は 0:guest, 1:member, 2:admin, 3:owner, 9:system
class AuthServiceProvider extends ServiceProvider
{
    /**
     * The policy mappings for the application.
     *
     * @var array<class-string, class-string>
     */
    protected $policies = [
        // 'App\Models\Model' => 'App\Policies\ModelPolicy',
    ];

    /**
     * Register any authentication / authorization services.
     */
    public function boot(): void
    {
        $this->registerPolicies();

        // role-greater-equal: 指定したrole以上か
        Gate::define('role-greater-equal', function (User $user, $role) {
            return isset($user->role) && $user->role >= $role;
        });
    }
}
