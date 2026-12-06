export function HomePanel({ userId, onSignOut }: { userId: string; onSignOut: () => void }) {
  return (
    <div className="card stack" data-testid="signed-in-home">
      <div className="row-between">
        <h1>Atrium</h1>
        <button type="button" className="btn btn-ghost" onClick={onSignOut}>
          Wyloguj
        </button>
      </div>
      <p className="muted">
        Jesteś zalogowany. Moduły (budżet, zakupy, kalendarz, trening) dołączą później jako osobne
        pakiety.
      </p>
      <p className="muted">
        Id użytkownika: <code>{userId}</code>
      </p>
    </div>
  );
}
