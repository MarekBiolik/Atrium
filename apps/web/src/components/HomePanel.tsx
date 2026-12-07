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
      <BudgetRoom userId={userId} supabase={supabase} onSignOut={onSignOut} />
    </div>
  );
}
