class StreakService {
    int st = 0;
    DateTime? llog;

    void updateStreak() {
        DateTime today = DateTime.now();
        if (llog == null) {
            st = 1;
        } else {
            int diff = today.difference(llog!).inDays;
            if (diff==1) {
                st++;
            } else if (diff>1) {
                st=1;
            }
        }
        llog = today;
    }
}