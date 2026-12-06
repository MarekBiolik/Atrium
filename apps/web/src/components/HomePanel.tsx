import { BudgetRoom } from '@budget-manager/room';
import '@budget-manager/room/styles.css';
import type { SupabaseClient } from '@supabase/supabase-js';

export function HomePanel({
  userId,
  supabase,
  onSignOut,
}: {
  userId: string;
  supabase: SupabaseClient;
  onSignOut: () => void;
}) {
  return (
    <div className="home-with-room" data-testid="signed-in-home">
      <header className="row-between shell-bar">
        <h1>Atrium</h1>
        <button type="button" className="btn btn-ghost" onClick={onSignOut}>
          Wyloguj
        </button>
      </header>
      <BudgetRoom userId={userId} supabase={supabase} />
    </div>
  );
}