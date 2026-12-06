import { useAuthSession } from '../hooks/useAuthSession';
import { defaultWebOrigin, getSupabase, oauthRedirectTo } from '../lib/supabaseClient';
import { HomePanel } from './HomePanel';

export function AuthPanel() {
  const { state, signInWithGoogle, signOut } = useAuthSession();

  if (state.status === 'loading') {
    return <p className="muted">Sprawdzanie sesji…</p>;
  }

  if (state.status === 'unconfigured') {
    return (
      <div className="card stack" data-testid="unconfigured-auth">
        <h1>Atrium</h1>
        <p className="muted">
          Brak konfiguracji Supabase. Skopiuj <code>.env.example</code> do <code>.env.local</code> i
          ustaw <code>VITE_SUPABASE_*</code> (tylko klucz anon).
        </p>
      </div>
    );
  }

  if (state.status === 'error') {
    return (
      <div className="card stack">
        <p className="error" role="alert">
          {state.message}
        </p>
        <button type="button" className="btn btn-primary" onClick={() => void signInWithGoogle()}>
          Spróbuj zalogować przez Google
        </button>
      </div>
    );
  }

  if (state.status === 'signed_in') {
    return (
      <HomePanel
        userId={state.session.user.id}
        supabase={getSupabase()!}
        onSignOut={() => void signOut()}
      />
    );
  }

  return (
    <div className="card stack" data-testid="signed-out-auth">
      <h1>Atrium</h1>
      <p className="muted">Jedno logowanie do późniejszych narzędzi domowych.</p>
      <button type="button" className="btn btn-primary" onClick={() => void signInWithGoogle()}>
        Zaloguj przez Google
      </button>
      <p className="muted">
        Powrót OAuth: <code>{oauthRedirectTo() || defaultWebOrigin}</code>
      </p>
    </div>
  );
}