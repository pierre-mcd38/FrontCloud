import { useState, useEffect } from 'react';
import './App.css';

interface Game {
  id: number;
  title: string;
  genre: string;
  platform: string;
  year: number;
}

function App() {
  const [games, setGames] = useState<Game[]>([]);
  const [formValues, setFormValues] = useState({
    title: '',
    genre: '',
    platform: '',
    year: new Date().getFullYear(),
  });
  const [editingId, setEditingId] = useState<number | null>(null);
  const [loading, setLoading] = useState(false);

  const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:3000/games';

  // Load games on mount
  useEffect(() => {
    loadGames();
  }, []);

  const loadGames = async () => {
    try {
      setLoading(true);
      const response = await fetch(API_URL);
      if (!response.ok) throw new Error('Failed to fetch games');
      const data = await response.json();
      setGames(data);
    } catch (error) {
      console.error('Error loading games:', error);
      alert('Erreur lors du chargement des jeux');
    } finally {
      setLoading(false);
    }
  };

  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const { name, value } = e.target;
    setFormValues(prev => ({
      ...prev,
      [name]: name === 'year' ? parseInt(value) : value,
    }));
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    try {
      const method = editingId ? 'PUT' : 'POST';
      const url = editingId ? `${API_URL}/${editingId}` : API_URL;

      const response = await fetch(url, {
        method,
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(formValues),
      });

      if (!response.ok) throw new Error(`Failed to ${editingId ? 'update' : 'create'} game`);

      resetForm();
      loadGames();
    } catch (error) {
      console.error('Error:', error);
      alert(`Erreur lors de la ${editingId ? 'modification' : 'création'} du jeu`);
    }
  };

  const handleEdit = async (id: number) => {
    try {
      const response = await fetch(`${API_URL}/${id}`);
      if (!response.ok) throw new Error('Failed to fetch game');
      const game = await response.json();
      setFormValues({
        title: game.title,
        genre: game.genre,
        platform: game.platform,
        year: game.year,
      });
      setEditingId(id);
    } catch (error) {
      console.error('Error:', error);
      alert('Erreur lors du chargement du jeu');
    }
  };

  const handleDelete = async (id: number) => {
    if (!window.confirm('Êtes-vous sûr ?')) return;
    try {
      const response = await fetch(`${API_URL}/${id}`, { method: 'DELETE' });
      if (!response.ok) throw new Error('Failed to delete game');
      loadGames();
    } catch (error) {
      console.error('Error:', error);
      alert('Erreur lors de la suppression');
    }
  };

  const resetForm = () => {
    setFormValues({
      title: '',
      genre: '',
      platform: '',
      year: new Date().getFullYear(),
    });
    setEditingId(null);
  };

  return (
    <div className="container">
      <h1>🎮 Games CRUD test apres push</h1>

      <form onSubmit={handleSubmit}>
        <input
          type="text"
          name="title"
          placeholder="Titre"
          value={formValues.title}
          onChange={handleInputChange}
          required
        />
        <input
          type="text"
          name="genre"
          placeholder="Genre"
          value={formValues.genre}
          onChange={handleInputChange}
          required
        />
        <input
          type="text"
          name="platform"
          placeholder="Plateforme"
          value={formValues.platform}
          onChange={handleInputChange}
          required
        />
        <input
          type="number"
          name="year"
          placeholder="Année"
          value={formValues.year}
          onChange={handleInputChange}
          required
        />
        <button type="submit">
          {editingId ? '✏️ Modifier' : '➕ Ajouter'}
        </button>
        {editingId && (
          <button type="button" onClick={resetForm} className="cancel-btn">
            ❌ Annuler
          </button>
        )}
      </form>

      {loading ? (
        <p>Chargement...</p>
      ) : (
        <ul className="games-list">
          {games.map(game => (
            <li key={game.id}>
              <span>
                <strong>{game.title}</strong> ({game.platform}) - {game.year}
              </span>
              <div className="actions">
                <button
                  className="edit"
                  onClick={() => handleEdit(game.id)}
                >
                  ✏️
                </button>
                <button
                  className="delete"
                  onClick={() => handleDelete(game.id)}
                >
                  🗑️
                </button>
              </div>
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}

export default App;
