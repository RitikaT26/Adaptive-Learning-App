String getNextLevel(int score) {
    if (score < 50) return "Easy";
    if (score < 80) return "Medium";
    return "Hard";
}